From: "Daniel S. Lee" <dan@danslee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] JetBrains Runtime Update
Date: Sun, 05 Nov 2023 02:38:03 +0000
Message-ID: <265559.patch.bdf519bec1f6@nixpkgs.nixlore.dev>
In-Reply-To: <265559@nixpkgs.nixlore.dev>
References: <265559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265559/commits/bdf519bec1f6876537eb7a4eea58e3ed5068790f
X-GitHub-Login: dan-smetana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the JetBrains runtime, enabling client-side decorations
for JetBrains IDEs among other things.
---
 .../compilers/jetbrains-jdk/default.nix         | 10 +++++-----
 .../compilers/jetbrains-jdk/jcef.nix            | 17 ++++++++++-------
 2 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 9d5e53700c17..2fdb99f62df0 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -36,8 +36,8 @@ let
 in
 openjdk17.overrideAttrs (oldAttrs: rec {
   pname = "jetbrains-jdk-jcef";
-  javaVersion = "17.0.7";
-  build = "829.16";
+  javaVersion = "17.0.8.1";
+  build = "1080.1";
   # To get the new tag:
   # git clone https://github.com/jetbrains/jetbrainsruntime
   # cd jetbrainsruntime
@@ -50,7 +50,7 @@ openjdk17.overrideAttrs (oldAttrs: rec {
     owner = "JetBrains";
     repo = "JetBrainsRuntime";
     rev = "jb${version}";
-    hash = "sha256-b3wW52knkYUeG8h4naTQLGUedhAMiPnUsn3zFAiJCwM=";
+    hash = "sha256-YLW/KX0aGgeWRJDKAv/DqSgtTxyz9xwg+2cGOn6OMnY=";
   };
 
   BOOT_JDK = openjdk17-bootstrap.home;
@@ -64,8 +64,8 @@ openjdk17.overrideAttrs (oldAttrs: rec {
   buildPhase = ''
     runHook preBuild
 
-    mkdir -p jcef_linux_${arch}/jmods
-    cp ${jetbrains.jcef}/* jcef_linux_${arch}/jmods
+    mkdir -p jcef_linux_${arch}/
+    cp -r ${jetbrains.jcef}/* jcef_linux_${arch}/
 
     sed \
         -e "s/OPENJDK_TAG=.*/OPENJDK_TAG=${openjdkTag}/" \
diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
index a36eae8be52d..a7a86c824d25 100644
--- a/pkgs/development/compilers/jetbrains-jdk/jcef.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
@@ -93,11 +93,11 @@ inherit (arches) depsArch projectArch targetArch;
 
 in stdenv.mkDerivation rec {
   pname = "jcef-jetbrains";
-  rev = "1ac1c682c497f2b864f86050796461f22935ea64";
+  rev = "3cc44b679366d3a62c2c30fb2ea2c941cfe08bc6";
   # This is the commit number
-  # Currently from the branch: https://github.com/JetBrains/jcef/tree/232
+  # Currently from the branch: https://github.com/JetBrains/jcef/tree/233
   # Run `git rev-list --count HEAD`
-  version = "672";
+  version = "691";
 
   nativeBuildInputs = [ cmake python3 jdk17 git rsync ant ninja ];
   buildInputs = [ libX11 libXdamage nss nspr ];
@@ -106,7 +106,7 @@ in stdenv.mkDerivation rec {
     owner = "jetbrains";
     repo = "jcef";
     inherit rev;
-    hash = "sha256-3HuW8upR/bZoK8euVti2KpCZh9xxfqgyHmgoG1NjxOI=";
+    hash = "sha256-2rnK9AjHcaj8J5BiixmvrSRACR/9WA1DYwpidxrw1fs=";
   };
   cef-bin = let
     name = "cef_binary_111.2.1+g870da30+chromium-111.0.5563.64_${platform}_minimal";
@@ -236,12 +236,15 @@ in stdenv.mkDerivation rec {
   dontStrip = debugBuild;
 
   postFixup = ''
+    mkdir $out/jmods
+    # create jcef.version file
+    bash "$JB_TOOLS_DIR"/common/create_version_file.sh $out/
     cd $unpacked/gluegen
-    jmod create --class-path gluegen-rt.jar --libs lib $out/gluegen.rt.jmod
+    jmod create --class-path gluegen-rt.jar --libs lib $out/jmods/gluegen.rt.jmod
     cd ../jogl
-    jmod create --module-path . --class-path jogl-all.jar --libs lib $out/jogl.all.jmod
+    jmod create --module-path . --class-path jogl-all.jar --libs lib $out/jmods/jogl.all.jmod
     cd ../jcef
-    jmod create --module-path . --class-path jcef.jar --libs lib $out/jcef.jmod
+    jmod create --module-path . --class-path jcef.jar --libs lib $out/jmods/jcef.jmod
   '';
 
   meta = {
