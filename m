From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/53] nixos/services.nar-serve: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:28 +0000
Message-ID: <361256.patch.cb9ab2d48386@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/cb9ab2d48386c0dd64aad4057a070b241d1cebe7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nar-serve.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/services/networking/nar-serve.nix b/nixos/modules/services/networking/nar-serve.nix
index 9982e75e68a7..ab879cfac516 100644
--- a/nixos/modules/services/networking/nar-serve.nix
+++ b/nixos/modules/services/networking/nar-serve.nix
@@ -4,7 +4,6 @@
   lib,
   ...
 }:
-
 let
   inherit (lib) mkOption types;
   cfg = config.services.nar-serve;
@@ -19,9 +18,7 @@ in
   options = {
     services.nar-serve = {
       enable = lib.mkEnableOption "serving NAR file contents via HTTP";
-
       package = lib.mkPackageOption pkgs "nar-serve" { };
-
       port = mkOption {
         type = types.port;
         default = 8383;
@@ -29,42 +26,35 @@ in
           Port number where nar-serve will listen on.
         '';
       };
-
       cacheURL = mkOption {
         type = types.str;
         default = "https://cache.nixos.org/";
         description = ''
           Binary cache URL to connect to.
-
           The URL format is compatible with the nix remote url style, such as:
           - http://, https:// for binary caches via HTTP or HTTPS
           - s3:// for binary caches stored in Amazon S3
           - gs:// for binary caches stored in Google Cloud Storage
         '';
       };
-
       domain = mkOption {
         type = types.str;
         default = "";
         description = ''
           When set, enables the feature of serving <nar-hash>.<domain>
           on top of <domain>/nix/store/<nar-hash>-<pname>.
-
           Useful to preview static websites where paths are absolute.
         '';
       };
     };
   };
-
   config = lib.mkIf cfg.enable {
     systemd.services.nar-serve = {
       description = "NAR server";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-
       environment.PORT = toString cfg.port;
       environment.NAR_CACHE_URL = cfg.cacheURL;
-
       serviceConfig = {
         Restart = "always";
         RestartSec = "5s";
