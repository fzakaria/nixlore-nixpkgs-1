From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modules/tailscale: inMemoryState -> state option
Date: Sat, 17 Feb 2024 02:32:01 +0000
Message-ID: <289431.patch.b1665dc8dfbf@nixpkgs.nixlore.dev>
In-Reply-To: <289431@nixpkgs.nixlore.dev>
References: <289431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289431/commits/b1665dc8dfbf8fbeecf82060c5317ee59984b440
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index e4bcb8bd869d..43b698b731de 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -67,10 +67,15 @@ in {
       example = ["--ssh"];
     };
 
-    inMemoryState = mkOption {
+    state = mkOption {
       description = lib.mdDoc "Use -state=mem: with tailscaled";
-      type = types.bool;
-      default = false;
+      type = with lib.types; nullOr (oneOf [
+        path
+        (strMatching "arn:aws:ssm:[^\s]+")
+        (strMatching "kube:[^\s]+")
+        (enum [ "mem:" ])
+      ]);
+      default = null;
     };
   };
 
@@ -86,7 +91,7 @@ in {
       ] ++ lib.optional config.networking.resolvconf.enable config.networking.resolvconf.package;
       serviceConfig.Environment = [
         "PORT=${toString cfg.port}"
-        ''"FLAGS=--tun=${lib.escapeShellArg cfg.interfaceName} ${lib.optionalString cfg.inMemoryState "--state=mem:"}"''
+        ''"FLAGS=--tun=${lib.escapeShellArg cfg.interfaceName} ${(lib.optionalString (cfg.state != null) "--state=${cfg.state}")}"''
       ] ++ (lib.optionals (cfg.permitCertUid != null) [
         "TS_PERMIT_CERT_UID=${cfg.permitCertUid}"
       ]);
