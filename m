From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] nixos/gtk.iconCache: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:21 +0000
Message-ID: <335603.patch.6b9c5be4a693@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/6b9c5be4a6931c7065d4c921a84af1776e627c81
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/gtk/gtk-icon-cache.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/config/gtk/gtk-icon-cache.nix b/nixos/modules/config/gtk/gtk-icon-cache.nix
index 0898260d4a59..d9d6031956a6 100644
--- a/nixos/modules/config/gtk/gtk-icon-cache.nix
+++ b/nixos/modules/config/gtk/gtk-icon-cache.nix
@@ -1,19 +1,17 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 {
   options = {
-    gtk.iconCache.enable = mkOption {
-      type = types.bool;
+    gtk.iconCache.enable = lib.mkOption {
+      type = lib.types.bool;
       default = config.services.xserver.enable;
-      defaultText = literalExpression "config.services.xserver.enable";
+      defaultText = lib.literalExpression "config.services.xserver.enable";
       description = ''
         Whether to build icon theme caches for GTK applications.
       '';
     };
   };
 
-  config = mkIf config.gtk.iconCache.enable {
+  config = lib.mkIf config.gtk.iconCache.enable {
 
     # (Re)build icon theme caches
     # ---------------------------
