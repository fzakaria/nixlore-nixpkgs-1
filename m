From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-jdk: 21.0.4 -> 21.0.6
Date: Sat, 24 May 2025 01:55:08 +0000
Message-ID: <410376.patch.140d3d0ba5cb@nixpkgs.nixlore.dev>
In-Reply-To: <410376@nixpkgs.nixlore.dev>
References: <410376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410376/commits/140d3d0ba5cb42ffd74ca2bf5f17ed49e86ec1b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d80991f44ce8e743324f243573a5df643ed73674)
---
 .../compilers/jetbrains-jdk/default.nix          |  8 ++++----
 .../development/compilers/jetbrains-jdk/jcef.nix | 16 ++++------------
 2 files changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 49182468edd8..6fe8da738991 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -41,21 +41,21 @@ let
 in
 jdk.overrideAttrs (oldAttrs: rec {
   pname = "jetbrains-jdk" + lib.optionalString withJcef "-jcef";
-  javaVersion = "21.0.4";
-  build = "598.4";
+  javaVersion = "21.0.6";
+  build = "895.109";
   # To get the new tag:
   # git clone https://github.com/jetbrains/jetbrainsruntime
   # cd jetbrainsruntime
   # git checkout jbr-release-${javaVersion}b${build}
   # git log --simplify-by-decoration --decorate=short --pretty=short | grep "jbr-" --color=never | cut -d "(" -f2 | cut -d ")" -f1 | awk '{print $2}' | sort -t "-" -k 2 -g | tail -n 1 | tr -d ","
-  openjdkTag = "jbr-21.0.4+8";
+  openjdkTag = "jbr-21.0.6+7";
   version = "${javaVersion}-b${build}";
 
   src = fetchFromGitHub {
     owner = "JetBrains";
     repo = "JetBrainsRuntime";
     rev = "jb${version}";
-    hash = "sha256-YF5Z1A4qmD9Z4TE6f2i8wv9ZD+NqHGY5Q0oIVQiC3Bg=";
+    hash = "sha256-Neh0PGer4JnNaForBKRlGPLft5cae5GktreyPRNjFCk=";
   };
 
   BOOT_JDK = jdk.home;
diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
index 7a7b98e510dd..179fb668fec0 100644
--- a/pkgs/development/compilers/jetbrains-jdk/jcef.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
@@ -105,11 +105,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "jcef-jetbrains";
-  rev = "34dfd656652c24da31b89c39d0885f284722eeaa";
+  rev = "7a7b9383b3bf39c850feb0d103c6b829e2f48a6b";
   # This is the commit number
-  # Currently from the branch: https://github.com/JetBrains/jcef/tree/242
+  # Currently from the branch: https://github.com/JetBrains/jcef/tree/251
   # Run `git rev-list --count HEAD`
-  version = "867";
+  version = "1014";
 
   nativeBuildInputs = [
     cmake
@@ -135,7 +135,7 @@ stdenv.mkDerivation rec {
     owner = "jetbrains";
     repo = "jcef";
     inherit rev;
-    hash = "sha256-JlTGKqvgdBpBs2xtFMTVJ/ZksT1uME/8a2g7niH2sq8=";
+    hash = "sha256-ZMxx5mwmsBiUneULHFUDOrJQ8yKuK9bfPz89vN31ql4=";
   };
   cef-bin =
     let
@@ -215,8 +215,6 @@ stdenv.mkDerivation rec {
       runHook preInstall
 
       export JCEF_ROOT_DIR=$(realpath ..)
-      export THRIFT_DIR="$JCEF_ROOT_DIR"/third_party/thrift
-      export THRIFT_JAR=libthrift-0.19.0.jar
       export OUT_NATIVE_DIR=$JCEF_ROOT_DIR/jcef_build/native/${buildType}
       export JB_TOOLS_DIR=$(realpath ../jb/tools)
       export JB_TOOLS_OS_DIR=$JB_TOOLS_DIR/linux
@@ -278,11 +276,6 @@ stdenv.mkDerivation rec {
     + ''
 
       cd ../jcef
-      cp "$THRIFT_DIR"/"$THRIFT_JAR" .
-      cp "$JB_TOOLS_DIR"/common/thrift-module-info.java module-info.java
-      javac --patch-module org.apache.thrift=$THRIFT_JAR module-info.java
-      jar uf $THRIFT_JAR module-info.class
-      rm module-info.class module-info.java
       cp "$OUT_CLS_DIR"/jcef.jar .
       mkdir lib
       cp -R "$OUT_NATIVE_DIR"/* lib
@@ -303,7 +296,6 @@ stdenv.mkDerivation rec {
     jmod create --module-path . --class-path jogl-all.jar --libs lib $out/jmods/jogl.all.jmod
     cd ../jcef
     jmod create --module-path . --class-path jcef.jar --libs lib $out/jmods/jcef.jmod
-    jmod create --module-path . --class-path $THRIFT_JAR $out/jmods/org.apache.thrift.jmod
 
     # stripJavaArchivesHook gets rid of jar file timestamps, but not of jmod file timestamps
     # We have to manually call strip-nondeterminism to do this for jmod files too
