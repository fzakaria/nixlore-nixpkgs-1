From: "Julius Marozas" <marozas.julius@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] key: 2.10.0 -> 2.12.1
Date: Tue, 17 Oct 2023 03:27:42 +0000
Message-ID: <261549.patch.f555240fcecf@nixpkgs.nixlore.dev>
In-Reply-To: <261549@nixpkgs.nixlore.dev>
References: <261549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261549/commits/f555240fcecfd5bb35f189a08f2927130d4dea41
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/key/default.nix             | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/science/logic/key/default.nix b/pkgs/applications/science/logic/key/default.nix
index 5a48abfc4aa4..b00d5680a6dd 100644
--- a/pkgs/applications/science/logic/key/default.nix
+++ b/pkgs/applications/science/logic/key/default.nix
@@ -1,7 +1,8 @@
 { lib, stdenv
 , fetchurl
 , jdk
-, gradle_7
+, gradle
+, git
 , perl
 , jre
 , makeWrapper
@@ -13,23 +14,23 @@
 
 let
   pname = "key";
-  version = "2.10.0";
+  version = "2.12.1";
   src = fetchurl {
-    url = "https://www.key-project.org/dist/${version}/key-${version}-sources.tgz";
-    sha256 = "1f201cbcflqd1z6ysrkh3mff5agspw3v74ybdc3s2lfdyz3b858w";
+    url = "https://github.com/KeYProject/key/archive/refs/tags/KEY-${version}.tar.gz";
+    sha256 = "sha256-yH64KZITKJuVVh9yVDp4rjS4KQg7ZL0txRZ497MfYq0=";
   };
-  sourceRoot = "key-${version}/key";
+  sourceRoot = "key-KEY-${version}";
 
   # fake build to pre-download deps into fixed-output derivation
   deps = stdenv.mkDerivation {
     pname = "${pname}-deps";
     inherit version src sourceRoot;
-    nativeBuildInputs = [ gradle_7 perl ];
+    nativeBuildInputs = [ gradle perl git ];
     buildPhase = ''
       export GRADLE_USER_HOME=$(mktemp -d)
       # https://github.com/gradle/gradle/issues/4426
       ${lib.optionalString stdenv.isDarwin "export TERM=dumb"}
-      gradle --no-daemon classes testClasses
+      gradle --console plain --no-daemon classes testClasses
     '';
     # perl code mavenizes pathes (com.squareup.okio/okio/1.13.0/a9283170b7305c8d92d25aff02a6ab7e45d06cbe/okio-1.13.0.jar -> com/squareup/okio/okio/1.13.0/okio-1.13.0.jar)
     installPhase = ''
@@ -39,14 +40,15 @@ let
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-GjBUwJxeyJA6vGrPQVtNpcHb4CJlNlY4kHt1PT21xjo=";
+    outputHash = "sha256-DiwqRCrgJtNYGrOABAHbmSyZcRzrFMtAmS+d0DaD6f4=";
   };
 in stdenv.mkDerivation rec {
   inherit pname version src sourceRoot;
 
   nativeBuildInputs = [
     jdk
-    gradle_7
+    gradle
+    git
     makeWrapper
     copyDesktopItems
   ];
@@ -65,9 +67,6 @@ in stdenv.mkDerivation rec {
     })
   ];
 
-  # disable tests (broken on darwin)
-  gradleAction = if stdenv.isDarwin then "assemble" else "build";
-
   buildPhase = ''
     runHook preBuild
 
@@ -78,7 +77,7 @@ in stdenv.mkDerivation rec {
     sed -ie "s#repositories {#repositories { maven { url '${deps}' }#g" build.gradle
     cat <(echo "pluginManagement { repositories { maven { url '${deps}' } } }") settings.gradle > settings_new.gradle
     mv settings_new.gradle settings.gradle
-    gradle --offline --no-daemon ${gradleAction}
+    gradle --console plain --offline --no-daemon assemble
 
     runHook postBuild
   '';
