From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] dotnet-sdk_8: fix AOT on darwin
Date: Thu, 20 Mar 2025 12:42:29 +0000
Message-ID: <391557.patch.75bd758a777b@nixpkgs.nixlore.dev>
In-Reply-To: <391557@nixpkgs.nixlore.dev>
References: <391557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391557/commits/75bd758a777bdde2c2b6509dba1cfe60e0c7629c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/vmr.nix | 30 +++++++++++------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index d6b92ecdb547..1dde990c509e 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -312,7 +312,6 @@ stdenv.mkDerivation rec {
           src/aspnetcore/Directory.Build.props
       ''
       + ''
-
         # stop passing -sdk without a path
         # stop using xcrun
         # add -module-cache-path to fix swift errors, see sandboxProfile
@@ -322,22 +321,21 @@ stdenv.mkDerivation rec {
           src/runtime/src/native/libs/System.Security.Cryptography.Native.Apple/CMakeLists.txt \
           --replace-fail ' -sdk ''${CMAKE_OSX_SYSROOT}' "" \
           --replace-fail 'xcrun swiftc' 'swiftc -module-cache-path "$ENV{HOME}/.cache/module-cache"'
+
+        # fix: strip: error: unknown argument '-n'
+        substituteInPlace \
+          src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.targets \
+      ''
+      + lib.optionalString (lib.versionAtLeast version "9") "  src/runtime/src/native/managed/native-library.targets \\\n"
+      + ''
+          --replace-fail ' -no_code_signature_warning' ""
+
+        # ld: library not found for -ld_classic
+        substituteInPlace \
+          src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
       ''
-      + lib.optionalString (lib.versionAtLeast version "9") (
-        ''
-          # fix: strip: error: unknown argument '-n'
-          substituteInPlace \
-            src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.targets \
-            src/runtime/src/native/managed/native-library.targets \
-            --replace-fail ' -no_code_signature_warning' ""
-
-          # ld: library not found for -ld_classic
-          substituteInPlace \
-            src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
-        ''
-        + lib.optionalString (lib.versionOlder version "10") "  src/runtime/src/coreclr/tools/aot/ILCompiler/ILCompiler.csproj \\\n"
-        + "  --replace-fail 'Include=\"-ld_classic\"' \"\"\n"
-      )
+      + lib.optionalString (lib.versionOlder version "10") "  src/runtime/src/coreclr/tools/aot/ILCompiler/ILCompiler.csproj \\\n"
+      + "  --replace-fail 'Include=\"-ld_classic\"' \"\"\n"
       + lib.optionalString (lib.versionOlder version "9") ''
         # [...]/build.proj(123,5): error : Did not find PDBs for the following SDK files:
         # [...]/build.proj(123,5): error : sdk/8.0.102/System.Resources.Extensions.dll
