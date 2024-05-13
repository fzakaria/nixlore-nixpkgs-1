From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] doc: extract optionsDoc into its own package
Date: Mon, 13 May 2024 20:23:10 +0000
Message-ID: <311459.patch.eac67316dc52@nixpkgs.nixlore.dev>
In-Reply-To: <311459@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459/commits/eac67316dc522d9c2f4d46e791e97bb9ddddfd10
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix                 | 25 +++----------------------
 doc/doc-support/options-doc.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 30 insertions(+), 22 deletions(-)
 create mode 100644 doc/doc-support/options-doc.nix

diff --git a/doc/default.nix b/doc/default.nix
index 7aa5760b02f7..c56920c482c9 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -1,7 +1,6 @@
 { pkgs ? (import ./.. { }), nixpkgs ? { }}:
 let
   inherit (pkgs) lib callPackage;
-  inherit (lib) hasPrefix removePrefix;
   fs = lib.fileset;
 
   common = import ./common.nix;
@@ -12,27 +11,9 @@ let
 
   epub = callPackage ./doc-support/epub.nix { };
 
-  # NB: This file describes the Nixpkgs manual, which happens to use module
-  #     docs infra originally developed for NixOS.
-  optionsDoc = pkgs.nixosOptionsDoc {
-    inherit (pkgs.lib.evalModules {
-      modules = [ ../pkgs/top-level/config.nix ];
-      class = "nixpkgsConfig";
-    }) options;
-    documentType = "none";
-    transformOptions = opt:
-      opt // {
-        declarations =
-          map
-            (decl:
-              if hasPrefix (toString ../..) (toString decl)
-              then
-                let subpath = removePrefix "/" (removePrefix (toString ../.) (toString decl));
-                in { url = "https://github.com/NixOS/nixpkgs/blob/master/${subpath}"; name = subpath; }
-              else decl)
-            opt.declarations;
-        };
-  };
+  # NB: This file describes the Nixpkgs manual, which happens to use module docs infra originally developed for NixOS.
+  optionsDoc = callPackage ./doc-support/options-doc.nix { };
+
 in pkgs.stdenv.mkDerivation {
   name = "nixpkgs-manual";
 
diff --git a/doc/doc-support/options-doc.nix b/doc/doc-support/options-doc.nix
new file mode 100644
index 000000000000..6405ef9efe6f
--- /dev/null
+++ b/doc/doc-support/options-doc.nix
@@ -0,0 +1,27 @@
+{ lib, nixosOptionsDoc }:
+
+let
+  modules = lib.evalModules {
+    modules = [ ../../pkgs/top-level/config.nix ];
+    class = "nixpkgsConfig";
+  };
+
+  root = toString ../..;
+
+  transformDeclaration =
+    decl:
+    let
+      declStr = toString decl;
+      subpath = lib.removePrefix "/" (lib.removePrefix root declStr);
+    in
+    assert lib.hasPrefix root declStr;
+    {
+      url = "https://github.com/NixOS/nixpkgs/blob/master/${subpath}";
+      name = subpath;
+    };
+in
+nixosOptionsDoc {
+  inherit (modules) options;
+  documentType = "none";
+  transformOptions = opt: opt // { declarations = map transformDeclaration opt.declarations; };
+}
