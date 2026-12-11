From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unar: modernize
Date: Fri, 11 Dec 2026 23:28:30 +0000
Message-ID: <601085.patch.6799ad950653@nixpkgs.nixlore.dev>
In-Reply-To: <601085@nixpkgs.nixlore.dev>
References: <601085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601085/commits/6799ad9506530dd06e106bf9666a992fa02cae19
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/un/unar/package.nix | 143 +++++++++++++++++--------------
 1 file changed, 78 insertions(+), 65 deletions(-)

diff --git a/pkgs/by-name/un/unar/package.nix b/pkgs/by-name/un/unar/package.nix
index ef4558bb0e8f..61d550564e34 100644
--- a/pkgs/by-name/un/unar/package.nix
+++ b/pkgs/by-name/un/unar/package.nix
@@ -1,110 +1,122 @@
 {
   lib,
-  clangStdenv,
   fetchFromGitHub,
-  installShellFiles,
-  gnustep-base,
   bzip2,
-  zlib,
+  clangStdenv,
+  gnustep-base,
   icu,
-  openssl,
+  installShellFiles,
+  runCommand,
   wavpack,
   xcbuildHook,
+  zlib,
 }:
-let
-  stdenv = clangStdenv;
-in
-stdenv.mkDerivation (finalAttrs: {
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "unar";
   version = "1.10.8";
 
-  srcs = [
-    (fetchFromGitHub rec {
-      owner = "MacPaw";
-      repo = "XADMaster";
-      name = repo;
-      rev = "v${finalAttrs.version}";
-      hash = "sha256-dmIyxpa3pq4ls4Grp0gy/6ZjcaA7rmobMn4h1inVgns=";
-    })
-    (fetchFromGitHub {
-      owner = "MacPaw";
-      repo = "universal-detector";
-      name = "UniversalDetector";
-      rev = "1.1";
-      hash = "sha256-6X1HtXhRuRwBOq5TAtL1I/vBBZokZOXIQ+oaRFigtv8=";
-    })
-  ];
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "MacPaw";
+    repo = "XADMaster";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dmIyxpa3pq4ls4Grp0gy/6ZjcaA7rmobMn4h1inVgns=";
+  };
 
   postPatch = ''
     substituteInPlace unar.m lsar.m \
       --replace-fail "v1.10.7" "v${finalAttrs.version}"
   ''
   + (
-    if stdenv.hostPlatform.isDarwin then
+    if clangStdenv.hostPlatform.isDarwin then
       ''
-        substituteInPlace "./XADMaster.xcodeproj/project.pbxproj" \
-          --replace "libstdc++.6.dylib" "libc++.1.dylib"
+        substituteInPlace XADMaster.xcodeproj/project.pbxproj \
+          --replace-fail "libstdc++.6.dylib" "libc++.1.dylib"
       ''
     else
       ''
-        for f in Makefile.linux ../UniversalDetector/Makefile.linux ; do
-          substituteInPlace $f \
-            --replace "= gcc" "=${stdenv.cc.targetPrefix}cc" \
-            --replace "= g++" "=${stdenv.cc.targetPrefix}c++" \
-            --replace "-DGNU_RUNTIME=1" "" \
-            --replace "-fgnu-runtime" "-fobjc-runtime=gnustep-2.0"
-        done
-
-        # we need to build inside this directory as well, so we have to make it writeable
-        chmod +w ../UniversalDetector -R
+        substituteInPlace Makefile.linux ../UniversalDetector/Makefile.linux \
+          --replace-fail "-fgnu-runtime" "-fobjc-runtime=gnustep-2.0"
       ''
   );
 
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [ xcbuildHook ];
+
   buildInputs = [
     bzip2
     icu
-    openssl
     wavpack
     zlib
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ gnustep-base ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuildHook ];
+  ++ lib.optionals clangStdenv.hostPlatform.isLinux [ gnustep-base ];
 
-  xcbuildFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-target unar"
-    "-target lsar"
-    "-configuration Release"
-    "MACOSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
+  makeFlags = [
+    "OBJCC=${clangStdenv.cc.targetPrefix}cc"
+    "CC=${clangStdenv.cc.targetPrefix}cc"
+    "CXX=${clangStdenv.cc.targetPrefix}c++"
+    "AR=${clangStdenv.cc.targetPrefix}ar"
   ];
 
-  makefile = lib.optionalString (!stdenv.hostPlatform.isDarwin) "Makefile.linux";
-
-  enableParallelBuilding = true;
-
-  dontConfigure = true;
-
-  sourceRoot = "XADMaster";
-
   installPhase = ''
     runHook preInstall
 
-    install -Dm555 -t $out/bin ${lib.optionalString stdenv.hostPlatform.isDarwin "Products/Release/"}{lsar,unar}
-    for f in lsar unar; do
-      installManPage ./Extra/$f.?
-      installShellCompletion --bash --name $f ./Extra/$f.bash_completion
-    done
+    install -Dm555 -t $out/bin ${lib.optionalString clangStdenv.hostPlatform.isDarwin "Products/Release/"}{lsar,unar}
 
     runHook postInstall
   '';
 
+  postInstall = ''
+    installManPage Extra/lsar.1 Extra/unar.1
+    installShellCompletion \
+      --bash --name lsar Extra/lsar.bash_completion \
+      --bash --name unar Extra/unar.bash_completion
+  '';
+
+  enableParallelBuilding = true;
+  makefile = "Makefile.linux";
+
+  postUnpack = ''
+    cp -r --no-preserve=mode ${finalAttrs.passthru.universal-detector} UniversalDetector
+  '';
+
   setupHook = ./setup-hook.sh;
 
+  xcbuildFlags = [
+    "-target"
+    "unar"
+    "-target"
+    "lsar"
+    "-configuration"
+    "Release"
+    "MACOSX_DEPLOYMENT_TARGET=${clangStdenv.hostPlatform.darwinMinVersion}"
+  ];
+
+  passthru = {
+    tests.extract =
+      runCommand "unar-test-extract" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+        ''
+          mkdir in
+          echo nixpkgs > in/a.txt
+          tar -cJf in.tar.xz in
+          lsar in.tar.xz | grep -F in/a.txt
+          unar -o out in.tar.xz
+          diff -r in out/in
+          touch $out
+        '';
+    universal-detector = fetchFromGitHub {
+      owner = "MacPaw";
+      repo = "universal-detector";
+      tag = "1.1";
+      hash = "sha256-6X1HtXhRuRwBOq5TAtL1I/vBBZokZOXIQ+oaRFigtv8=";
+    };
+  };
+
   meta = {
-    homepage = "https://theunarchiver.com";
     description = "Archive unpacker program";
     longDescription = ''
       The Unarchiver is an archive unpacker program with support for the popular
@@ -113,9 +125,10 @@ stdenv.mkDerivation (finalAttrs: {
       Compact Pro, Packit, cpio, compress (.Z), ARJ, ARC, PAK, ACE, ZOO, LZH,
       ADF, DMS, LZX, PowerPacker, LBR, Squeeze, Crunch, and other old formats.
     '';
+    homepage = "https://theunarchiver.com";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ peterhoeg ];
-    mainProgram = "unar";
     platforms = lib.platforms.unix;
+    mainProgram = "unar";
   };
 })
