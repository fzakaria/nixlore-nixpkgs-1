From: "Steven Kou" <skykinetic@stevenkou.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] antlr4.runtime.cpp: fix paths in generated cmakefile
Date: Wed, 17 Jan 2024 07:26:51 +0000
Message-ID: <281477.patch.156f62147ef0@nixpkgs.nixlore.dev>
In-Reply-To: <281477@nixpkgs.nixlore.dev>
References: <281477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281477/commits/156f62147ef02063c86f72dda85df875c596d4c9
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cmakefile for runtime config makes references to the binary outputs
but due to the package producing multiple outputs which separates the
library from includes, the path to the library directory is broken.

The library path has been corrected and the header path is also fixed
to avoid unnecessary hardcoding.
---
 pkgs/development/tools/parsing/antlr/4.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
index f575110b87fd..6075dd5ced66 100644
--- a/pkgs/development/tools/parsing/antlr/4.nix
+++ b/pkgs/development/tools/parsing/antlr/4.nix
@@ -96,6 +96,18 @@ let
 
         cmakeFlags = extraCppCmakeFlags;
 
+        # Fix CMake paths caused by multiple outputs
+        preFixup = lib.optionalString
+          # v4.9 has a bug where the files are not installed
+          (builtins.compareVersions version "4.10" != -1
+          || builtins.compareVersions version "4.9" == -1)
+          ''
+            subdir="antlr4${lib.optionalString (builtins.compareVersions version "4.8" != 0) "-runtime"}"
+            substituteInPlace $out/lib/cmake/$subdir/antlr4-runtime-config.cmake \
+              --replace $dev/include/antlr4-runtime $\{PACKAGE_PREFIX_DIR}/include/antlr4-runtime \
+              --replace $\{PACKAGE_PREFIX_DIR}/lib $out/lib
+          '';
+
         meta = with lib; {
           description = "C++ target for ANTLR 4";
           homepage = "https://www.antlr.org/";
