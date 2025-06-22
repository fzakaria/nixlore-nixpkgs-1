From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: assert postgresql is below v17
Date: Sun, 22 Jun 2025 15:42:17 +0000
Message-ID: <418962.rc2160385072@nixpkgs.nixlore.dev>
In-Reply-To: <418962.rc2160379648@nixpkgs.nixlore.dev>
References: <418962@nixpkgs.nixlore.dev> <418962.rc2160379648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418962#discussion_r2160385072
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -232,6 +232,10 @@ in
>  
>      services.postgresql = mkIf cfg.database.enable {
>        enable = true;
> +      package =
> +        lib.warnIf (lib.versionOlder "1.135.3" pkgs.immich.version)
> +          "nixos/immich: the services.postgresql.packge override may not be needed anymore."
> +          pkgs.postgresql_16;

Example:
```patch
diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 508f6e85eb87..5e5325e2547f 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -228,14 +228,14 @@ in
         assertion = !isPostgresUnixSocket -> cfg.secretsFile != null;
         message = "A secrets file containing at least the database password must be provided when unix sockets are not used.";
       }
+      {
+        assertion = lib.versionOlder config.services.postgresql.package.version "17.0.0";
+        message = "Immich is not compatible with PostgreSQL version 17 or later.";
+      }
     ];
 
     services.postgresql = mkIf cfg.database.enable {
       enable = true;
-      package =
-        lib.warnIf (lib.versionOlder "1.135.3" pkgs.immich.version)
-          "nixos/immich: the services.postgresql.packge override may not be needed anymore."
-          pkgs.postgresql_16;
       ensureDatabases = mkIf cfg.database.createDB [ cfg.database.name ];
       ensureUsers = mkIf cfg.database.createDB [
         {
diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index 550a1630bda8..305db7f1a201 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -18,6 +18,8 @@
         enable = true;
         environment.IMMICH_LOG_LEVEL = "verbose";
       };
+
+      services.postgresql.package = pkgs.postgresql_16;
     };
 
   testScript = ''

```
