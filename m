From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] wip
Date: Fri, 23 Feb 2024 08:34:40 +0000
Message-ID: <290808.patch.e2534cf8e0d5@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808/commits/e2534cf8e0d58284b5dfbb596b4834d925807279
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/17.nix    |  5 ++---
 .../compilers/corretto/mk-corretto.nix        | 19 ++++++++++++++++---
 pkgs/top-level/java-packages.nix              |  3 +--
 3 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/corretto/17.nix b/pkgs/development/compilers/corretto/17.nix
index 558c1e7e675a..66f8468a4b1d 100644
--- a/pkgs/development/compilers/corretto/17.nix
+++ b/pkgs/development/compilers/corretto/17.nix
@@ -11,13 +11,12 @@
 , xcbuild
 , zip
 , coreutils
-, xattr
-, setfile
+, darwin
 }:
 
 let
   corretto = import ./mk-corretto.nix {
-    inherit lib stdenv autoconf rsync runCommand testers which xcbuild zip coreutils xattr setfile;
+    inherit lib stdenv autoconf rsync runCommand testers which xcbuild zip coreutils darwin;
     jdk = jdk17;
     gradle = gradle_7;
     version = "17.0.8.8.1";
diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index adcd5efd734a..49a555d39a43 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -12,8 +12,7 @@
 , xcbuild
 , zip
 , coreutils
-, xattr
-, setfile
+, darwin
 }:
 
 # Each Corretto version is based on a corresponding OpenJDK version. So
@@ -28,12 +27,26 @@ let
   # The version scheme is different between OpenJDK & Corretto.
   # See https://github.com/corretto/corretto-17/blob/release-17.0.8.8.1/build.gradle#L40
   # "major.minor.security.build.revision"
+  #
+  appleFrameworks = darwin.apple_sdk_11_0.frameworks;
+  metalFrameworks = [
+    appleFrameworks.Accelerate
+    appleFrameworks.Metal
+    appleFrameworks.MetalKit
+    appleFrameworks.MetalPerformanceShaders
+  ];
+
 in
 jdk.overrideAttrs (finalAttrs: oldAttrs: {
   inherit pname version src;
   name = "${pname}-${version}";
 
-  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ jdk gradle rsync ] ++ lib.optionals stdenv.isDarwin [ coreutils zip autoconf which xcbuild xattr setfile ];
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ jdk gradle rsync ] ++ lib.optionals stdenv.isDarwin
+    (
+    [ coreutils zip autoconf which xcbuild darwin.xattr darwin.stubs.setfile ]
+      ++
+      metalFrameworks
+    );
 
   configurePhase = ''
     runHook preConfigure
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 5ce121017268..fb24984c3257 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -97,8 +97,7 @@ in {
 
     corretto11 = callPackage ../development/compilers/corretto/11.nix { };
     corretto17 = callPackage ../development/compilers/corretto/17.nix {
-      xattr=darwin.xattr;
-      setfile=darwin.stubs.setfile;
+      darwin=darwin;
     };
     corretto19 = callPackage ../development/compilers/corretto/19.nix { };
 
