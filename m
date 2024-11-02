From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: parameterize native compilation patch
Date: Sat, 02 Nov 2024 14:24:50 +0000
Message-ID: <353137.patch.e0a0fad44dd6@nixpkgs.nixlore.dev>
In-Reply-To: <353137@nixpkgs.nixlore.dev>
References: <353137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353137/commits/e0a0fad44dd6182277a4906c0df3357535746b87
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/emacs/make-emacs.nix | 45 +++++++++++--------
 .../emacs/native-comp-driver-options-29.patch | 19 ++++++++
 .../emacs/native-comp-driver-options.patch    | 19 --------
 pkgs/applications/editors/emacs/sources.nix   | 34 +++++++++++++-
 4 files changed, 77 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/native-comp-driver-options-29.patch
 delete mode 100644 pkgs/applications/editors/emacs/native-comp-driver-options.patch

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 7bae78f35e70..b3dc012b4313 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -2,6 +2,7 @@
 , version
 , variant
 , src
+, templateNativeCompDriverOptionsPatch
 , patches ? _: [ ]
 , meta
 }:
@@ -147,25 +148,31 @@ mkDerivation (finalAttrs: {
 
   inherit src;
 
-  patches = patches fetchpatch ++ lib.optionals withNativeCompilation [
-    (substituteAll {
-      src = if lib.versionOlder finalAttrs.version "29"
-            then ./native-comp-driver-options-28.patch
-            else if lib.versionOlder finalAttrs.version "30"
-            then ./native-comp-driver-options.patch
-            else ./native-comp-driver-options-30.patch;
-      backendPath = (lib.concatStringsSep " "
-        (builtins.map (x: ''"-B${x}"'') ([
-          # Paths necessary so the JIT compiler finds its libraries:
-          "${lib.getLib libgccjit}/lib"
-        ] ++ libGccJitLibraryPaths ++ [
-          # Executable paths necessary for compilation (ld, as):
-          "${lib.getBin stdenv.cc.cc}/bin"
-          "${lib.getBin stdenv.cc.bintools}/bin"
-          "${lib.getBin stdenv.cc.bintools.bintools}/bin"
-        ])));
-    })
-  ];
+  patches =
+    patches fetchpatch
+    ++ lib.optionals withNativeCompilation [
+      substituteAll
+      {
+        src = templateNativeCompDriverOptionsPatch;
+        backendPath = (
+          lib.concatStringsSep " " (
+            builtins.map (x: ''"-B${x}"'') (
+              [
+                # Paths necessary so the JIT compiler finds its libraries:
+                "${lib.getLib libgccjit}/lib"
+              ]
+              ++ libGccJitLibraryPaths
+              ++ [
+                # Executable paths necessary for compilation (ld, as):
+                "${lib.getBin stdenv.cc.cc}/bin"
+                "${lib.getBin stdenv.cc.bintools}/bin"
+                "${lib.getBin stdenv.cc.bintools.bintools}/bin"
+              ]
+            )
+          )
+        );
+      }
+    ];
 
   postPatch = lib.concatStringsSep "\n" [
     (lib.optionalString srcRepo ''
diff --git a/pkgs/applications/editors/emacs/native-comp-driver-options-29.patch b/pkgs/applications/editors/emacs/native-comp-driver-options-29.patch
new file mode 100644
index 000000000000..58eee35aed0a
--- /dev/null
+++ b/pkgs/applications/editors/emacs/native-comp-driver-options-29.patch
@@ -0,0 +1,19 @@
+diff --git a/lisp/emacs-lisp/comp.el b/lisp/emacs-lisp/comp.el
+index 2c9b79334b..50c6b5ac85 100644
+--- a/lisp/emacs-lisp/comp.el
++++ b/lisp/emacs-lisp/comp.el
+@@ -178,8 +178,9 @@ native-comp-compiler-options
+   :type '(repeat string)
+   :version "28.1")
+ 
+-(defcustom native-comp-driver-options (when (eq system-type 'darwin)
+-                                        '("-Wl,-w"))
++(defcustom native-comp-driver-options (append (when (eq system-type 'darwin)
++                                                '("-Wl,-w"))
++                                              '(@backendPath@))
+   "Options passed verbatim to the native compiler's back-end driver.
+ Note that not all options are meaningful; typically only the options
+ affecting the assembler and linker are likely to be useful.
+-- 
+2.37.3
+
diff --git a/pkgs/applications/editors/emacs/native-comp-driver-options.patch b/pkgs/applications/editors/emacs/native-comp-driver-options.patch
deleted file mode 100644
index 58eee35aed0a..000000000000
--- a/pkgs/applications/editors/emacs/native-comp-driver-options.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/lisp/emacs-lisp/comp.el b/lisp/emacs-lisp/comp.el
-index 2c9b79334b..50c6b5ac85 100644
---- a/lisp/emacs-lisp/comp.el
-+++ b/lisp/emacs-lisp/comp.el
-@@ -178,8 +178,9 @@ native-comp-compiler-options
-   :type '(repeat string)
-   :version "28.1")
- 
--(defcustom native-comp-driver-options (when (eq system-type 'darwin)
--                                        '("-Wl,-w"))
-+(defcustom native-comp-driver-options (append (when (eq system-type 'darwin)
-+                                                '("-Wl,-w"))
-+                                              '(@backendPath@))
-   "Options passed verbatim to the native compiler's back-end driver.
- Note that not all options are meaningful; typically only the options
- affecting the assembler and linker are likely to be useful.
--- 
-2.37.3
-
diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 521a3d83a097..a30baea8b780 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -4,8 +4,8 @@
 }:
 
 let
-  mkArgs = { pname, version, variant, patches ? _: [ ], rev, hash }: {
-    inherit pname version variant patches;
+  mkArgs = { pname, version, variant, templateNativeCompDriverOptionsPatch, patches ? _: [ ], rev, hash }: {
+    inherit pname version variant templateNativeCompDriverOptionsPatch patches;
 
     src = {
       "mainline" = (fetchFromSavannah {
@@ -75,6 +75,12 @@ in
     variant = "mainline";
     rev = "28.2";
     hash = "sha256-4oSLcUDR0MOEt53QOiZSVU8kPJ67GwugmBxdX3F15Ag=";
+    # We are using builtins.path because renaming the patch file triggers a rebuild
+    # See: https://nix.dev/guides/best-practices#reproducible-source-paths
+    templateNativeCompDriverOptionsPatch = builtins.path {
+      name = "native-comp-driver-options.patch";
+      path = ./native-comp-driver-options-28.patch;
+    };
     patches = fetchpatch: [
       # CVE-2022-45939
       (fetchpatch {
@@ -110,6 +116,12 @@ in
     variant = "mainline";
     rev = "29.4";
     hash = "sha256-FCP6ySkN9mAdp2T09n6foS2OciqZXc/54guRZ0B4Z2s=";
+    # We are using builtins.path because renaming the patch file triggers a rebuild
+    # See: https://nix.dev/guides/best-practices#reproducible-source-paths
+    templateNativeCompDriverOptionsPatch = builtins.path {
+      name = "native-comp-driver-options.patch";
+      path = ./native-comp-driver-options-29.patch;
+    };
   });
 
   emacs30 = import ./make-emacs.nix (mkArgs {
@@ -118,6 +130,12 @@ in
     variant = "mainline";
     rev = "30.0.92";
     hash = "sha256-V2TXLemSCIPTpg6RDChv4va7pHfVcqSMw/EWqvlRQ1o=";
+    # We are using builtins.path because renaming the patch file triggers a rebuild
+    # See: https://nix.dev/guides/best-practices#reproducible-source-paths
+    templateNativeCompDriverOptionsPatch = builtins.path {
+      name = "native-comp-driver-options.patch";
+      path = ./native-comp-driver-options-30.patch;
+    };
   });
 
   emacs28-macport = import ./make-emacs.nix (mkArgs {
@@ -126,6 +144,12 @@ in
     variant = "macport";
     rev = "emacs-28.2-mac-9.1";
     hash = "sha256-Ne2jQ2nVLNiQmnkkOXVc5AkLVkTpm8pFC7VNY2gQjPE=";
+    # We are using builtins.path because renaming the patch file triggers a rebuild
+    # See: https://nix.dev/guides/best-practices#reproducible-source-paths
+    templateNativeCompDriverOptionsPatch = builtins.path {
+      name = "native-comp-driver-options.patch";
+      path = ./native-comp-driver-options-28.patch;
+    };
     patches = fetchpatch: [
       # CVE-2022-45939
       (fetchpatch {
@@ -155,5 +179,11 @@ in
     variant = "macport";
     rev = "emacs-29.1-mac-10.0";
     hash = "sha256-TE829qJdPjeOQ+kD0SfyO8d5YpJjBge/g+nScwj+XVU=";
+    # We are using builtins.path because renaming the patch file triggers a rebuild
+    # See: https://nix.dev/guides/best-practices#reproducible-source-paths
+    templateNativeCompDriverOptionsPatch = builtins.path {
+      name = "native-comp-driver-options.patch";
+      path = ./native-comp-driver-options-29.patch;
+    };
   });
 }
