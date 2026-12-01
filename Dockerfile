# Etapa 1 - Compilar usando maven
FROM maven:3.9-eclipse-temurin-21 as construccion
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -q -DskipTests package

# Etapa 2 - Ejecutar
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=construccion /app/target/*.jar app.jar

# Usar el perfirl de produccion
ENV SPRING_PROFILES_ACTIVE=prod

# Use el 75% de memoria del contenedor
CMD ["java", "-XX:MaxRAMPercentage=75", "-jar", "app.jar"]