From: "zimward" <96021122+zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildFHSEnv: fully seperate env building and bw runscript
Date: Mon, 25 Nov 2024 12:18:42 +0000
Message-ID: <358977.patch.52016869e0ce@nixpkgs.nixlore.dev>
In-Reply-To: <358977@nixpkgs.nixlore.dev>
References: <358977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358977/commits/52016869e0cef0bbb3d97d84016794ce36ab1e0f
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-fhsenv-bubblewrap/buildFHSEnv.nix   |  3 ---
 .../build-fhsenv-bubblewrap/default.nix       | 12 ++++++++-
 .../build-fhsenv-bubblewrap/wrapper.nix       | 26 ++-----------------
 3 files changed, 13 insertions(+), 28 deletions(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
index ef9735590ad1..56f3ec5f315a 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
@@ -2,8 +2,6 @@
   lib,
   stdenv,
   runCommandLocal,
-  buildEnv,
-  writeText,
   writeShellScriptBin,
   pkgs,
   pkgsHostTarget,
@@ -15,7 +13,6 @@
   multiPkgs ? pkgs: [ ],
   multiArch ? false, # Whether to include 32bit packages
   includeClosures ? false, # Whether to include closures of all packages
-  nativeBuildInputs ? [ ],
   extraBuildCommands ? "",
   extraBuildCommandsMulti ? "",
   extraOutputsToInstall ? [ ],
diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 344c135ef910..22f0b5ec6683 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -1 +1,11 @@
-{ lib, callPackage }: lib.makeOverridable (args: (callPackage ./wrapper.nix { }) args)
+{ lib, callPackage }:
+lib.makeOverridable (
+  args:
+  let
+    buildFHSEnv = callPackage ./buildFHSEnv.nix { };
+    fhsenv = buildFHSEnv args;
+
+    wrapper = callPackage ./wrapper.nix { };
+  in
+  wrapper fhsenv args
+)
diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/wrapper.nix b/pkgs/build-support/build-fhsenv-bubblewrap/wrapper.nix
index e23d5040aa09..5b27df1ebab6 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/wrapper.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/wrapper.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  callPackage,
   runCommandLocal,
   writeShellScript,
   glibc,
@@ -11,6 +10,8 @@
   bubblewrap,
 }:
 
+fhsenv:
+
 {
   pname ? throw "You must provide either `name` or `pname`",
   version ? throw "You must provide either `name` or `version`",
@@ -52,8 +53,6 @@ let
     splitString
     ;
 
-  inherit (lib.attrsets) removeAttrs;
-
   # The splicing code does not handle `pkgsi686Linux` well, so we have to be
   # explicit about which package set it's coming from.
   inherit (pkgsHostTarget) pkgsi686Linux;
@@ -68,27 +67,6 @@ let
     ]
   ) args;
 
-  buildFHSEnv = callPackage ./buildFHSEnv.nix { };
-
-  fhsenv = buildFHSEnv (
-    removeAttrs args [
-      "runScript"
-      "extraInstallCommands"
-      "meta"
-      "passthru"
-      "extraPreBwrapCmds"
-      "extraBwrapArgs"
-      "dieWithParent"
-      "unshareUser"
-      "unshareCgroup"
-      "unshareUts"
-      "unshareNet"
-      "unsharePid"
-      "unshareIpc"
-      "privateTmp"
-    ]
-  );
-
   etcBindEntries =
     let
       files = [
