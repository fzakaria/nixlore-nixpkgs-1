From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] corretto: add missing autoconf dependency
Date: Fri, 23 Feb 2024 08:34:37 +0000
Message-ID: <290808.patch.ad70200fc52e@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808/commits/ad70200fc52e220150f7ec6739537bf6cfa832b0
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/11.nix          | 10 ++++++----
 pkgs/development/compilers/corretto/17.nix          | 10 ++++++----
 pkgs/development/compilers/corretto/19.nix          | 10 ++++++----
 pkgs/development/compilers/corretto/mk-corretto.nix | 13 +++++++++++--
 4 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/corretto/11.nix b/pkgs/development/compilers/corretto/11.nix
index 9e61e133f4cf..e5af5c3a55d6 100644
--- a/pkgs/development/compilers/corretto/11.nix
+++ b/pkgs/development/compilers/corretto/11.nix
@@ -1,17 +1,19 @@
-{ corretto11
-, fetchFromGitHub
-, gradle_7
+{ fetchFromGitHub
 , jdk11
 , lib
 , stdenv
+, autoconf
+, gradle_7
 , rsync
 , runCommand
 , testers
+, which
+, xcbuild
 }:
 
 let
   corretto = import ./mk-corretto.nix {
-    inherit lib stdenv rsync runCommand testers;
+    inherit lib stdenv autoconf rsync runCommand testers which xcbuild;
     jdk = jdk11;
     gradle = gradle_7;
     version = "11.0.20.9.1";
diff --git a/pkgs/development/compilers/corretto/17.nix b/pkgs/development/compilers/corretto/17.nix
index 308750356c2a..089371541671 100644
--- a/pkgs/development/compilers/corretto/17.nix
+++ b/pkgs/development/compilers/corretto/17.nix
@@ -1,17 +1,19 @@
-{ corretto17
-, fetchFromGitHub
-, gradle_7
+{ fetchFromGitHub
 , jdk17
 , lib
 , stdenv
+, autoconf
+, gradle_7
 , rsync
 , runCommand
 , testers
+, which
+, xcbuild
 }:
 
 let
   corretto = import ./mk-corretto.nix {
-    inherit lib stdenv rsync runCommand testers;
+    inherit lib stdenv autoconf rsync runCommand testers which xcbuild;
     jdk = jdk17;
     gradle = gradle_7;
     version = "17.0.8.8.1";
diff --git a/pkgs/development/compilers/corretto/19.nix b/pkgs/development/compilers/corretto/19.nix
index ea1fcc1aee1b..73712ea22903 100644
--- a/pkgs/development/compilers/corretto/19.nix
+++ b/pkgs/development/compilers/corretto/19.nix
@@ -1,17 +1,19 @@
-{ corretto19
-, fetchFromGitHub
-, gradle_7
+{ fetchFromGitHub
 , jdk19
 , lib
 , stdenv
+, autoconf
+, gradle_7
 , rsync
 , runCommand
 , testers
+, which
+, xcbuild
 }:
 
 let
   corretto = import ./mk-corretto.nix {
-    inherit lib stdenv rsync runCommand testers;
+    inherit lib stdenv autoconf rsync runCommand testers which xcbuild;
     jdk = jdk19;
     gradle = gradle_7;
     version = "19.0.2.7.1";
diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index adc6a86d98e2..41aa21dc437d 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -3,10 +3,13 @@
 , src
 , lib
 , stdenv
+, autoconf
 , gradle
 , rsync
 , runCommand
 , testers
+, which
+, xcbuild
 }:
 
 # Each Corretto version is based on a corresponding OpenJDK version. So
@@ -26,7 +29,7 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
   inherit pname version src;
   name = "${pname}-${version}";
 
-  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ jdk gradle rsync ];
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ jdk gradle rsync ] ++ lib.optionals stdenv.isDarwin [ autoconf which xcbuild ];
 
   dontConfigure = true;
 
@@ -49,15 +52,21 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
       # one is at mac/tar.
       task =
         if stdenv.isDarwin then
-          ":installers:mac:tar:packageBuildResults"
+          ":installers:mac:tar:packaging"
         else ":installers:linux:universal:tar:packageBuildResults";
     in
     ''
       runHook preBuild
 
+      # Fix "Failed to load native library 'libnative-platform.dylib' for Mac
+      # OS X ..." because $HOME/.gradle is not accessible.
+      export GRADLE_USER_HOME=$(mktemp -d)
+
       # Corretto's actual built is triggered via `gradle`.
       gradle --console=plain --no-daemon ${task}
 
+      set -xv
+
       # Prepare for the installPhase so that it looks like if a normal
       # OpenJDK had been built.
       dir=build/jdkImageName/images
