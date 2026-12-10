From: "PierreBorine" <git@thecakeis.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yaziPlugins: support scoped grammar aliases
Date: Thu, 10 Dec 2026 01:06:49 +0000
Message-ID: <600115.patch.9a8b03debd69@nixpkgs.nixlore.dev>
In-Reply-To: <600115@nixpkgs.nixlore.dev>
References: <600115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600115/commits/9a8b03debd69cb1106f88ad7f5f92b8448e3150e
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows adding removal notices or renaming aliases to Yazi plugins.
---
 pkgs/by-name/ya/yazi/plugins/aliases.nix | 13 +++++++++++
 pkgs/by-name/ya/yazi/plugins/default.nix | 29 +++++++++++++++++-------
 2 files changed, 34 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/aliases.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/aliases.nix b/pkgs/by-name/ya/yazi/plugins/aliases.nix
new file mode 100644
index 000000000000..3a32c1344083
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/aliases.nix
@@ -0,0 +1,13 @@
+# Deprecated aliases - for backward compatibility
+lib: _final: prev:
+let
+  checkInPlugins =
+    name: alias:
+    if builtins.hasAttr name prev then throw "Alias ${name} is still in yaziPlugins" else alias;
+
+  mapAliases = lib.mapAttrs checkInPlugins;
+in
+mapAliases {
+  # keep-sorted start block=yes
+  # keep-sorted end
+}
diff --git a/pkgs/by-name/ya/yazi/plugins/default.nix b/pkgs/by-name/ya/yazi/plugins/default.nix
index e028c313b148..fd0ff66c60a4 100644
--- a/pkgs/by-name/ya/yazi/plugins/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/default.nix
@@ -1,10 +1,13 @@
 {
   lib,
+  config,
   callPackage,
   stdenvNoCC,
   writeShellScript,
 }:
 let
+  inherit (lib) extends;
+
   root = ./.;
   updateScript = ./update.py;
 
@@ -12,7 +15,7 @@ let
     constructDrv = stdenvNoCC.mkDerivation;
 
     extendDrvArgs =
-      finalAttrs:
+      _finalAttrs:
       {
         pname,
         src,
@@ -72,12 +75,22 @@ let
   };
 
   call = name: callPackage (root + "/${name}") { inherit mkYaziPlugin; };
+
+  initialPackages = _self: { };
+
+  aliases = final: prev: lib.optionalAttrs config.allowAliases (import ./aliases.nix lib final prev);
+
+  plugins =
+    _final: _prev:
+    lib.pipe root [
+      builtins.readDir
+      (lib.filterAttrs (_: type: type == "directory"))
+      (builtins.mapAttrs (name: _: call name))
+    ];
 in
-lib.pipe root [
-  builtins.readDir
-  (lib.filterAttrs (_: type: type == "directory"))
-  (builtins.mapAttrs (name: _: call name))
+lib.pipe initialPackages [
+  (extends plugins)
+  (extends aliases)
+  (extends (_: _: { inherit mkYaziPlugin; }))
+  lib.makeExtensible
 ]
-// {
-  inherit mkYaziPlugin;
-}
