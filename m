From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mealie: add extraOptions to allow setting trusted proxies for OIDC redirect uri
Date: Mon, 19 May 2025 19:59:23 +0000
Message-ID: <408843.patch.a7f40a2648fe@nixpkgs.nixlore.dev>
In-Reply-To: <408843@nixpkgs.nixlore.dev>
References: <408843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408843/commits/a7f40a2648fe922f00d83491b605e3bec292e940
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mealie.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
index 82c7aca6acbe..1b22fcfd35c8 100644
--- a/nixos/modules/services/web-apps/mealie.nix
+++ b/nixos/modules/services/web-apps/mealie.nix
@@ -42,7 +42,10 @@ in
     extraOptions = lib.mkOption {
       type = lib.types.listOf lib.types.str;
       default = [ ];
-      example = [ "--forwarded-allow-ips=10.44.0.11" ];
+      example = [
+        "--log-level"
+        "debug"
+      ];
       description = ''
         Specifies extra command line arguments to pass to mealie (Gunicorn).
       '';
@@ -69,12 +72,6 @@ in
         '';
       };
     };
-
-    trustedProxies = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
-      default = [ ];
-      description = "A list of trusted proxies. You must set this when you are using OIDC behind https, otherwise the generated redirect url will have the wrong url scheme.";
-    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -111,10 +108,6 @@ in
       POSTGRES_URL_OVERRIDE = "postgresql://mealie:@/mealie?host=/run/postgresql";
     };
 
-    services.mealie.extraOptions = lib.mkIf (cfg.trustedProxies != [ ]) [
-      "--forwarded-allow-ips=${lib.concatStringsSep "," cfg.trustedProxies}"
-    ];
-
     services.postgresql = lib.mkIf cfg.database.createLocally {
       enable = true;
       ensureDatabases = [ "mealie" ];
