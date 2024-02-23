From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] fix missing dependencies
Date: Fri, 23 Feb 2024 08:34:39 +0000
Message-ID: <290808.patch.f82ab17abea4@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808/commits/f82ab17abea47b23c9baf566d614ccb688404eb7
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/17.nix          | 6 +++++-
 pkgs/development/compilers/corretto/mk-corretto.nix | 7 +++++--
 pkgs/top-level/java-packages.nix                    | 5 ++++-
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/corretto/17.nix b/pkgs/development/compilers/corretto/17.nix
index 089371541671..558c1e7e675a 100644
--- a/pkgs/development/compilers/corretto/17.nix
+++ b/pkgs/development/compilers/corretto/17.nix
@@ -9,11 +9,15 @@
 , testers
 , which
 , xcbuild
+, zip
+, coreutils
+, xattr
+, setfile
 }:
 
 let
   corretto = import ./mk-corretto.nix {
-    inherit lib stdenv autoconf rsync runCommand testers which xcbuild;
+    inherit lib stdenv autoconf rsync runCommand testers which xcbuild zip coreutils xattr setfile;
     jdk = jdk17;
     gradle = gradle_7;
     version = "17.0.8.8.1";
diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index b21b97c6eafa..adcd5efd734a 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -10,6 +10,10 @@
 , testers
 , which
 , xcbuild
+, zip
+, coreutils
+, xattr
+, setfile
 }:
 
 # Each Corretto version is based on a corresponding OpenJDK version. So
@@ -29,9 +33,8 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
   inherit pname version src;
   name = "${pname}-${version}";
 
-  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ jdk gradle rsync ] ++ lib.optionals stdenv.isDarwin [ autoconf which xcbuild ];
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ jdk gradle rsync ] ++ lib.optionals stdenv.isDarwin [ coreutils zip autoconf which xcbuild xattr setfile ];
 
-  # dontConfigure = true;
   configurePhase = ''
     runHook preConfigure
 
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 4c2fd0d4251e..5ce121017268 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -96,7 +96,10 @@ in {
       ../development/compilers/adoptopenjdk-bin/jdk17-darwin.nix;
 
     corretto11 = callPackage ../development/compilers/corretto/11.nix { };
-    corretto17 = callPackage ../development/compilers/corretto/17.nix { };
+    corretto17 = callPackage ../development/compilers/corretto/17.nix {
+      xattr=darwin.xattr;
+      setfile=darwin.stubs.setfile;
+    };
     corretto19 = callPackage ../development/compilers/corretto/19.nix { };
 
     openjdk8-bootstrap = mkBootstrap adoptopenjdk-8
