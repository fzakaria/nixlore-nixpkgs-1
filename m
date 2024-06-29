From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module services.keycloak add support for plain database url connection.
Date: Sat, 29 Jun 2024 11:59:52 +0000
Message-ID: <323357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323357
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The keycloak module in nixpkgs is lacking a way to directly appoint a db-url connection, namely

```
              "trustCertificateKeyStorePassword=notsosecretpassword"
            ]);
            dbProps = if cfg.database.type == "postgresql" then postgresParams else mariadbParams;
          in
          mkMerge [
            {
              db = if cfg.database.type == "postgresql" then "postgres" else cfg.database.type;
              db-username = if databaseActuallyCreateLocally then "keycloak" else cfg.database.username;
              db-password._secret = cfg.database.passwordFile;
              db-url-host = cfg.database.host;
              db-url-port = toString cfg.database.port;
              db-url-database = if databaseActuallyCreateLocally then "keycloak" else cfg.database.name;
              db-url-properties = prefixUnlessEmpty "?" dbProps;
              db-url = null;
            }
            (mkIf (cfg.sslCertificate != null && cfg.sslCertificateKey != null) {
              https-certificate-file = "/run/keycloak/ssl/ssl_cert";
              https-certificate-key-file = "/run/keycloak/ssl/ssl_key";
            })
          ];
```

which is very inconvenient to connect to a non-standard unix daemon socket for postgresql. This is common in containerized cases.

Maybe I should notify the maintainer @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323357
