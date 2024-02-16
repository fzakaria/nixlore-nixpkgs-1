From: "rw" <rw@jjk.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] use extraDaemonFlags to pass args to tailscaled, also removes interfaceName as an option
Date: Fri, 16 Feb 2024 21:39:07 +0000
Message-ID: <289386.patch.4d59ff080238@nixpkgs.nixlore.dev>
In-Reply-To: <289386@nixpkgs.nixlore.dev>
References: <289386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289386/commits/4d59ff080238a342a99853f1e2431fb8c67da5a7
X-GitHub-Login: r33drichards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index f11fe57d6ce5..5193ed6e2a9d 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -17,12 +17,6 @@ in {
       description = lib.mdDoc "The port to listen on for tunnel traffic (0=autoselect).";
     };
 
-    interfaceName = mkOption {
-      type = types.str;
-      default = "tailscale0";
-      description = lib.mdDoc ''The interface name for tunnel traffic. Use "userspace-networking" (beta) to not use TUN.'';
-    };
-
     permitCertUid = mkOption {
       type = types.nullOr types.nonEmptyStr;
       default = null;
@@ -66,6 +60,13 @@ in {
       default = [];
       example = ["--ssh"];
     };
+
+    extraDaemonFlags = mkOption {
+      description = lib.mdDoc "Extra flags to pass to {command}`tailscaled`.";
+      type = types.listOf types.str;
+      default = [];
+      example = ["--state=mem:"];
+    };
   };
 
   config = mkIf cfg.enable {
@@ -80,7 +81,7 @@ in {
       ] ++ lib.optional config.networking.resolvconf.enable config.networking.resolvconf.package;
       serviceConfig.Environment = [
         "PORT=${toString cfg.port}"
-        ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName}"''
+        ''"FLAGS=${lib.escapeShellArg cfg.extraDaemonFlags}"''
       ] ++ (lib.optionals (cfg.permitCertUid != null) [
         "TS_PERMIT_CERT_UID=${cfg.permitCertUid}"
       ]);
