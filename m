From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: add an extraPackages option
Date: Sun, 05 Jan 2025 08:44:54 +0000
Message-ID: <371084.patch.7cd6171d76ed@nixpkgs.nixlore.dev>
In-Reply-To: <371084@nixpkgs.nixlore.dev>
References: <371084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371084/commits/7cd6171d76edb250a5fb2821894c0e8aa58acb96
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an extraPackages option to easily add packages to nextcloud's PATH.
---
 nixos/modules/services/web-apps/nextcloud.nix | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 64c17aa44b4a..f74a50362dd1 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -323,6 +323,15 @@ in {
       '';
     };
 
+    extraPackages = mkOption {
+      type = types.listOf types.package;
+      example = literalExpression "[ pkgs.ffmpeg ]";
+      description = ''
+        Extra packages to make available to nextcloud's PATH.
+        Add `pkgs.ffmpeg` here to enable video thumbnail generation.
+      '';
+    };
+
     phpExtraExtensions = mkOption {
       type = with types; functionTo (listOf package);
       default = all: [];
@@ -1072,7 +1081,16 @@ in {
           phpPackage = phpPackage;
           phpEnv = {
             NEXTCLOUD_CONFIG_DIR = "${datadir}/config";
-            PATH = "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin";
+            PATH = lib.makeBinPath (
+              [
+                "/run/wrappers"
+                "/nix/var/nix/profiles/default"
+                "/run/current-system/sw"
+                "/usr"
+                "" # adds "/bin" to PATH
+              ]
+              ++ cfg.extraPackages
+            );
           };
           settings = mapAttrs (name: mkDefault) {
             "listen.owner" = config.services.nginx.user;
