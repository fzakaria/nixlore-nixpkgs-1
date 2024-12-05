From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keycloak (26.0.6) start-dev fails: Failed to run 'build' command.
Date: Thu, 05 Dec 2024 23:07:22 +0000
Message-ID: <362240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362240
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Starting Keycloak with `start-dev` fails with a build command error.
```
$  kc.sh start-dev
Updating the configuration and installing your custom providers, if any. Please wait.
The DelayedHandler was closed before any children handlers were configured. Messages will be written to stderr.
2024-12-05 17:30:00,450 DEBUG [org.jboss.logging] (main) Logging Provider: org.jboss.logging.JBossLogManagerProvider

2024-12-05 17:30:00,601 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource io.smallrye.config.ConfigSourceContext$ConfigSourceContextConfigSource with ordinal 2147483647

2024-12-05 17:30:00,601 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648

2024-12-05 17:30:00,604 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource io.smallrye.config.ConfigSourceContext$ConfigSourceContextConfigSource with ordinal 2147483647

2024-12-05 17:30:00,604 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648

2024-12-05 17:30:00,605 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=CliConfigSource] with ordinal 600

2024-12-05 17:30:00,605 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource KcEnvVarConfigSource with ordinal 500

2024-12-05 17:30:00,605 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource QuarkusProperties with ordinal 450

2024-12-05 17:30:00,605 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource SysPropConfigSource with ordinal 400

2024-12-05 17:30:00,605 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource EnvConfigSource with ordinal 300

2024-12-05 17:30:00,605 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=jar:file:///nix/store/012r5rf9l9mgylcy80nbl5yrj7x4c2ag-keycloak-26.0.6/lib/app/keycloak.jar!/application.properties] with ordinal 250

2024-12-05 17:30:00,605 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PropertiesConfigSource[source=jar:file:///nix/store/012r5rf9l9mgylcy80nbl5yrj7x4c2ag-keycloak-26.0.6/lib/lib/main/org.keycloak.keycloak-quarkus-server-26.0.6.jar!/application.properties] with ordinal 250

2024-12-05 17:30:00,605 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource PersistedConfigSource with ordinal 200

2024-12-05 17:30:00,605 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource jar:file:///nix/store/012r5rf9l9mgylcy80nbl5yrj7x4c2ag-keycloak-26.0.6/lib/lib/main/org.keycloak.keycloak-quarkus-server-26.0.6.jar!/META-INF/keycloak.conf with ordinal 150

2024-12-05 17:30:00,605 DEBUG [io.smallrye.config] (main) SRCFG01006: Loaded ConfigSource DefaultValuesConfigSource with ordinal -2147483648

2024-12-05 17:30:00,630 TRACE [java.io.serialization] (main) Builtin factory: null -> new: null

2024-12-05 17:30:00,656 TRACE [java.io.serialization] (main) Builtin factory: null -> new: null

ERROR: Failed to run 'build' command.
For more details run the same command passing the '--verbose' option. Also you can use '--help' to see the details about the usage of the particular command.
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. nix-shell -p keycloak
2. kc.sh start-dev

## Expected behavior
```
nix-shell -p zulu
curl -LO https://github.com/keycloak/keycloak/releases/download/26.0.7/keycloak-26.0.7.tar.gz
tar -zxf keycloak-26.0.7.tar.gz
cd keycloak-26.0.7
bin/kc.sh start-dev
2024-12-05 17:51:44,200 INFO  [org.keycloak.quarkus.runtime.storage.infinispan.CacheManagerFactory] (main) Starting Infinispan embedded cache manager
2024-12-05 17:51:44,278 INFO  [org.keycloak.quarkus.runtime.storage.infinispan.CacheManagerFactory] (main) Persistent user sessions enabled and no memory limit found in configuration. Setting max entries for sessions to 10000 entries.
2024-12-05 17:51:44,278 INFO  [org.keycloak.quarkus.runtime.storage.infinispan.CacheManagerFactory] (main) Persistent user sessions enabled and no memory limit found in configuration. Setting max entries for clientSessions to 10000 entries.
2024-12-05 17:51:44,279 INFO  [org.keycloak.quarkus.runtime.storage.infinispan.CacheManagerFactory] (main) Persistent user sessions enabled and no memory limit found in configuration. Setting max entries for offlineSessions to 10000 entries.
2024-12-05 17:51:44,279 INFO  [org.keycloak.quarkus.runtime.storage.infinispan.CacheManagerFactory] (main) Persistent user sessions enabled and no memory limit found in configuration. Setting max entries for offlineClientSessions to 10000 entries.
2024-12-05 17:51:44,474 INFO  [org.infinispan.CONTAINER] (ForkJoinPool.commonPool-worker-1) ISPN000556: Starting user marshaller 'org.infinispan.commons.marshall.ImmutableProtoStreamMarshaller'
2024-12-05 17:51:44,838 INFO  [org.keycloak.connections.infinispan.DefaultInfinispanConnectionProviderFactory] (main) Node name: node_534130, Site name: null
2024-12-05 17:51:44,843 INFO  [org.keycloak.broker.provider.AbstractIdentityProviderMapper] (main) Registering class org.keycloak.broker.provider.mappersync.ConfigSyncEventListener
2024-12-05 17:51:45,295 WARN  [io.agroal.pool] (main) Datasource '<default>': JDBC resources leaked: 1 ResultSet(s) and 0 Statement(s)
2024-12-05 17:51:45,358 INFO  [io.quarkus] (main) Keycloak 26.0.7 on JVM (powered by Quarkus 3.15.1) started in 7.716s. Listening on: http://0.0.0.0:8080
2024-12-05 17:51:45,359 INFO  [io.quarkus] (main) Profile dev activated.
2024-12-05 17:51:45,359 INFO  [io.quarkus] (main) Installed features: [agroal, cdi, hibernate-orm, jdbc-h2, keycloak, narayana-jta, opentelemetry, reactive-routes, rest, rest-jackson, smallrye-context-propagation, vertx]
2024-12-05 17:51:45,363 WARN  [org.keycloak.quarkus.runtime.KeycloakMain] (main) Running the server in development mode. DO NOT use this configuration in production.
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7-xanmod1, NixOS, 25.05 (Warbler), 25.05beta710087.23e89b7da85c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - channels(deftdawg): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@ngerstle @nickcao @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362240
