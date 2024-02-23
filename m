From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] wip on correto11 build
Date: Fri, 23 Feb 2024 08:34:41 +0000
Message-ID: <290808.patch.c6584912be2f@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808/commits/c6584912be2fadc6c7ba3cb9c284ecc0e3645e13
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/11.nix    |  5 ++-
 .../compilers/corretto/mk-corretto.nix        | 34 ++++++-------------
 2 files changed, 14 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/compilers/corretto/11.nix b/pkgs/development/compilers/corretto/11.nix
index e5af5c3a55d6..f7b897224ca8 100644
--- a/pkgs/development/compilers/corretto/11.nix
+++ b/pkgs/development/compilers/corretto/11.nix
@@ -9,11 +9,14 @@
 , testers
 , which
 , xcbuild
+, zip
+, darwin
+, cups
 }:
 
 let
   corretto = import ./mk-corretto.nix {
-    inherit lib stdenv autoconf rsync runCommand testers which xcbuild;
+    inherit lib stdenv autoconf rsync runCommand testers which xcbuild zip darwin cups;
     jdk = jdk11;
     gradle = gradle_7;
     version = "11.0.20.9.1";
diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index 49a555d39a43..b2bbbbdd3104 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -11,8 +11,8 @@
 , which
 , xcbuild
 , zip
-, coreutils
 , darwin
+, cups
 }:
 
 # Each Corretto version is based on a corresponding OpenJDK version. So
@@ -28,33 +28,17 @@ let
   # See https://github.com/corretto/corretto-17/blob/release-17.0.8.8.1/build.gradle#L40
   # "major.minor.security.build.revision"
   #
-  appleFrameworks = darwin.apple_sdk_11_0.frameworks;
-  metalFrameworks = [
-    appleFrameworks.Accelerate
-    appleFrameworks.Metal
-    appleFrameworks.MetalKit
-    appleFrameworks.MetalPerformanceShaders
-  ];
-
 in
 jdk.overrideAttrs (finalAttrs: oldAttrs: {
   inherit pname version src;
   name = "${pname}-${version}";
 
-  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ jdk gradle rsync ] ++ lib.optionals stdenv.isDarwin
-    (
-    [ coreutils zip autoconf which xcbuild darwin.xattr darwin.stubs.setfile ]
-      ++
-      metalFrameworks
-    );
-
-  configurePhase = ''
-    runHook preConfigure
+      # Fix "error: 'ptrauth.h' file not found"
+  env.NIX_CFLAGS_COMPILE="-I${darwin.xnu}/Library/Frameworks/Kernel.framework/Versions/A/Headers";
 
-    bash configure --with-xcode-path=$(xcode-select -p)
 
-    runHook postConfigure
-  '';
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ jdk gradle rsync ] ++ lib.optionals stdenv.isDarwin [ zip autoconf which xcbuild darwin.xattr darwin.stubs.setfile cups darwin.xnu ];
+   
 
   postPatch = ''
     # The rpm/deb task definitions require a Gradle plugin which we don't
@@ -85,10 +69,12 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
       # OS X ..." because $HOME/.gradle is not accessible.
       export GRADLE_USER_HOME=$(mktemp -d)
 
-      # Corretto's actual built is triggered via `gradle`.
-      gradle --console=plain --no-daemon ${task}
+      # Fix "configure: error: Invalid SDK or SYSROOT path, dependent framework headers not found"
+      # Fix error: 'new' file not found
+      # Fix missing cups
+      export EXTRA_CORRETTO_CONFIG_OPTIONS="--with-xcode-path=$(xcode-select -p) --disable-precompiled-headers --with-cups=${cups.dev}"
 
-      set -xv
+      gradle -Pcorretto.extra_config="$EXTRA_CORRETTO_CONFIG_OPTIONS" --console=plain --no-daemon ${task}
 
       # Prepare for the installPhase so that it looks like if a normal
       # OpenJDK had been built.
