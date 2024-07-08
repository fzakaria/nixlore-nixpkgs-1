From: "jrester" <jrester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minio: replace deprecated --config-dir with --certs-dir
Date: Mon, 08 Jul 2024 09:02:51 +0000
Message-ID: <288183.rc1668265823@nixpkgs.nixlore.dev>
In-Reply-To: <288183.rc1485725560@nixpkgs.nixlore.dev>
References: <288183@nixpkgs.nixlore.dev> <288183.rc1485725560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288183#discussion_r1668265823
X-GitHub-Login: jrester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -34,7 +34,7 @@ in
>        description = lib.mdDoc "The list of data directories or nodes for storing the objects. Use one path for regular operation and the minimum of 4 endpoints for Erasure Code mode.";
>      };
>  
> -    configDir = mkOption {
> +    certsDir = mkOption {

@mfrw Although I am no expert, but maybe this would do the trick:

```diff
diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
index 4ddd90bfa3ed..8a3b482d98a2 100644
--- a/nixos/modules/services/web-servers/minio.nix
+++ b/nixos/modules/services/web-servers/minio.nix
@@ -89,6 +89,11 @@ in
   };
 
   config = mkIf cfg.enable {
+    imports = [(lib.mkRenamedOptionModuleWith { 
+      sinceRelease = 2411;
+      from = ["services" "minio" "configDir"]; 
+      to = ["services" "minio" "certsDir" ];
+    })];
     warnings = optional ((cfg.accessKey != "") || (cfg.secretKey != "")) "services.minio.`accessKey` and services.minio.`secretKey` are deprecated, please use services.minio.`rootCredentialsFile` instead.";
 
     systemd = lib.mkMerge [{

```
