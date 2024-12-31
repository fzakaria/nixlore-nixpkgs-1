From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ghostty: cleanup darwin/linux package split
Date: Tue, 31 Dec 2024 00:47:12 +0000
Message-ID: <369529.patch.61b8f5547df0@nixpkgs.nixlore.dev>
In-Reply-To: <369529@nixpkgs.nixlore.dev>
References: <369529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369529/commits/61b8f5547df07242f3f4ea2e109af8a1a0c67acf
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing these variables around through `callPackage` is very messy and
pointlessly exposes an internal implementation detail. This also fixes
`nix edit`, `:e` in `nix repl`, etc.
---
 pkgs/by-name/gh/ghostty/darwin.nix  |  8 +--
 pkgs/by-name/gh/ghostty/linux.nix   | 12 ----
 pkgs/by-name/gh/ghostty/package.nix | 92 +++++++++++++----------------
 3 files changed, 43 insertions(+), 69 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty/darwin.nix b/pkgs/by-name/gh/ghostty/darwin.nix
index adb3ec14988e..d0007e0f0658 100644
--- a/pkgs/by-name/gh/ghostty/darwin.nix
+++ b/pkgs/by-name/gh/ghostty/darwin.nix
@@ -1,8 +1,4 @@
 {
-  pname,
-  version,
-  outputs,
-  meta,
   lib,
   stdenvNoCC,
   fetchurl,
@@ -11,8 +7,6 @@
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
-  inherit pname version outputs;
-
   src = fetchurl {
     url = "https://release.files.ghostty.org/${finalAttrs.version}/Ghostty.dmg";
     sha256 = "sha256-CR96Kz9BYKFtfVKygiEku51XFJk4FfYqfXACeYQ3JlI=";
@@ -56,7 +50,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       done
     '';
 
-  meta = meta // {
+  meta = {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/gh/ghostty/linux.nix b/pkgs/by-name/gh/ghostty/linux.nix
index ce2d6010f2b0..68ab956772f3 100644
--- a/pkgs/by-name/gh/ghostty/linux.nix
+++ b/pkgs/by-name/gh/ghostty/linux.nix
@@ -1,8 +1,4 @@
 {
-  pname,
-  version,
-  outputs,
-  meta,
   lib,
   stdenv,
   bzip2,
@@ -47,13 +43,6 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  inherit
-    pname
-    version
-    outputs
-    meta
-    ;
-
   src = fetchFromGitHub {
     owner = "ghostty-org";
     repo = "ghostty";
@@ -174,5 +163,4 @@ stdenv.mkDerivation (finalAttrs: {
       nixos = nixosTests.terminal-emulators.ghostty;
     };
   };
-
 })
diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index faa55c552978..335aadffea68 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -1,63 +1,55 @@
 {
-  stdenvNoCC,
-  callPackage,
   lib,
+  stdenv,
+  callPackage,
 }:
 
 let
-  pname = "ghostty";
-  version = "1.0.0";
-  outputs = [
-    "out"
-    "man"
-    "shell_integration"
-    "terminfo"
-    "vim"
-  ];
-  meta = {
-    description = "Fast, native, feature-rich terminal emulator pushing modern features";
-    longDescription = ''
-      Ghostty is a terminal emulator that differentiates itself by being
-      fast, feature-rich, and native. While there are many excellent terminal
-      emulators available, they all force you to choose between speed,
-      features, or native UIs. Ghostty provides all three.
-    '';
-    homepage = "https://ghostty.org/";
-    downloadPage = "https://ghostty.org/download";
+  package = callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) { };
+in
 
-    license = lib.licenses.mit;
-    mainProgram = "ghostty";
-    maintainers = with lib.maintainers; [
-      jcollie
-      pluiedev
-      getchoo
-      DimitarNestorov
-    ];
-    outputsToInstall = [
+package.overrideAttrs (
+  finalAttrs: oldAttrs: {
+    pname = "ghostty";
+    version = "1.0.0";
+
+    outputs = [
       "out"
       "man"
       "shell_integration"
       "terminfo"
+      "vim"
     ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-in
 
-if stdenvNoCC.hostPlatform.isDarwin then
-  callPackage ./darwin.nix {
-    inherit
-      pname
-      version
-      outputs
-      meta
-      ;
-  }
-else
-  callPackage ./linux.nix {
-    inherit
-      pname
-      version
-      outputs
-      meta
-      ;
+    # Point `nix edit`, etc. to the file that defines the attribute
+    pos = builtins.unsafeGetAttrPos "src" finalAttrs;
+
+    meta = lib.recursiveUpdate (oldAttrs.meta or { }) {
+      description = "Fast, native, feature-rich terminal emulator pushing modern features";
+      longDescription = ''
+        Ghostty is a terminal emulator that differentiates itself by being
+        fast, feature-rich, and native. While there are many excellent terminal
+        emulators available, they all force you to choose between speed,
+        features, or native UIs. Ghostty provides all three.
+      '';
+      homepage = "https://ghostty.org/";
+      downloadPage = "https://ghostty.org/download";
+
+      license = lib.licenses.mit;
+      mainProgram = "ghostty";
+      maintainers = with lib.maintainers; [
+        jcollie
+        pluiedev
+        getchoo
+        DimitarNestorov
+      ];
+      outputsToInstall = [
+        "out"
+        "man"
+        "shell_integration"
+        "terminfo"
+      ];
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    };
   }
+)
