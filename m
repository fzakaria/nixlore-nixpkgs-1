From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/50] nixos/services.xserver.xkb.extraLayouts: remove `with lib;`
Date: Mon, 30 Dec 2024 15:15:59 +0000
Message-ID: <369419.patch.4c8347ad68f5@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419/commits/4c8347ad68f5ded7986bb33ca6ef8026b5a34b1e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/extra-layouts.nix | 39 +++++++++-----------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
index 0327609c25cd..e5e294a5c175 100644
--- a/nixos/modules/services/x11/extra-layouts.nix
+++ b/nixos/modules/services/x11/extra-layouts.nix
@@ -4,29 +4,26 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   layouts = config.services.xserver.xkb.extraLayouts;
 
   layoutOpts = {
     options = {
-      description = mkOption {
-        type = types.str;
+      description = lib.mkOption {
+        type = lib.types.str;
         description = "A short description of the layout.";
       };
 
-      languages = mkOption {
-        type = types.listOf types.str;
+      languages = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         description = ''
           A list of languages provided by the layout.
           (Use ISO 639-2 codes, for example: "eng" for english)
         '';
       };
 
-      compatFile = mkOption {
-        type = types.nullOr types.path;
+      compatFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
           The path to the xkb compat file.
@@ -36,8 +33,8 @@ let
         '';
       };
 
-      geometryFile = mkOption {
-        type = types.nullOr types.path;
+      geometryFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
           The path to the xkb geometry file.
@@ -47,8 +44,8 @@ let
         '';
       };
 
-      keycodesFile = mkOption {
-        type = types.nullOr types.path;
+      keycodesFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
           The path to the xkb keycodes file.
@@ -58,8 +55,8 @@ let
         '';
       };
 
-      symbolsFile = mkOption {
-        type = types.nullOr types.path;
+      symbolsFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
           The path to the xkb symbols file.
@@ -69,8 +66,8 @@ let
         '';
       };
 
-      typesFile = mkOption {
-        type = types.nullOr types.path;
+      typesFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
           The path to the xkb types file.
@@ -111,10 +108,10 @@ in
   ###### interface
 
   options.services.xserver.xkb = {
-    extraLayouts = mkOption {
-      type = types.attrsOf (types.submodule layoutOpts);
+    extraLayouts = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.submodule layoutOpts);
       default = { };
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           mine = {
             description = "My custom xkb layout.";
@@ -136,7 +133,7 @@ in
 
   ###### implementation
 
-  config = mkIf (layouts != { }) {
+  config = lib.mkIf (layouts != { }) {
 
     environment.sessionVariables = {
       # runtime override supported by multiple libraries e. g. libxkbcommon
