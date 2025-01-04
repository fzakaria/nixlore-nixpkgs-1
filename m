From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua-language-server: fix cross compiling
Date: Sat, 04 Jan 2025 21:57:42 +0000
Message-ID: <370992.patch.1c88edbc9ea3@nixpkgs.nixlore.dev>
In-Reply-To: <370992@nixpkgs.nixlore.dev>
References: <370992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370992/commits/1c88edbc9ea341f953006722f9b4e3744542c178
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lu/lua-language-server/package.nix        | 52 +++++++++----------
 1 file changed, 25 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/lu/lua-language-server/package.nix b/pkgs/by-name/lu/lua-language-server/package.nix
index c861eb855584..5a073a476bec 100644
--- a/pkgs/by-name/lu/lua-language-server/package.nix
+++ b/pkgs/by-name/lu/lua-language-server/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  buildPackages,
 
   # nativeBuildInputs
   ninja,
@@ -14,7 +15,9 @@
   versionCheckHook,
   nix-update-script,
 }:
-
+let
+  target = if stdenv.hostPlatform.isDarwin then "macos" else "linux";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lua-language-server";
   version = "3.13.4";
@@ -32,15 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs =
-    [
-      fmt
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      rsync
-    ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    rsync
+  ];
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    buildPackages.fmt
+  ];
 
-  env.NIX_LDFLAGS = "-lfmt";
+  env.NIX_LDFLAGS_FOR_BUILD = "-lfmt";
 
   postPatch =
     ''
@@ -64,38 +68,32 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "require 'tclient.tests.load-relative-library'" ""
 
       pushd 3rd/luamake
+
+      sed -i compile/ninja/${target}.ninja \
+        -e '/c++/s,$cc,${buildPackages.stdenv.cc.targetPrefix}cc,' \
+        -e '/test.lua/s,= .*,= true,' \
+        -e '/ldl/s,$cc,${buildPackages.stdenv.cc.targetPrefix}cc,' \
+        -e 's/cc = .*/cc = ${buildPackages.stdenv.cc.targetPrefix}cc/g'
+      sed -i scripts/compiler/gcc.lua \
+        -e '/cxx_/s,$cc,${buildPackages.stdenv.cc.targetPrefix}cc,'
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin (
-      # This package uses the program clang for C and C++ files. The language
-      # is selected via the command line argument -std, but this do not work
-      # in combination with the nixpkgs clang wrapper. Therefor we have to
-      # find all c++ compiler statements and replace $cc (which expands to
-      # clang) with clang++.
-      ''
-        sed -i compile/ninja/macos.ninja \
-          -e '/c++/s,$cc,clang++,' \
-          -e '/test.lua/s,= .*,= true,' \
-          -e '/ldl/s,$cc,clang++,'
-        sed -i scripts/compiler/gcc.lua \
-          -e '/cxx_/s,$cc,clang++,'
-      ''
       # Avoid relying on ditto (impure)
-      + ''
+      ''
         substituteInPlace compile/ninja/macos.ninja \
           --replace-fail "ditto" "rsync -a"
 
         substituteInPlace scripts/writer.lua \
           --replace-fail "ditto" "rsync -a"
-      ''
-    );
+      '');
 
   ninjaFlags = [
-    "-fcompile/ninja/${if stdenv.hostPlatform.isDarwin then "macos" else "linux"}.ninja"
+    "-fcompile/ninja/${target}.ninja"
   ];
 
   postBuild = ''
     popd
-    ./3rd/luamake/luamake rebuild
+    ./3rd/luamake/luamake rebuild -cc ${stdenv.cc.targetPrefix}cc
   '';
 
   installPhase = ''
