From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] dotnet-sdk_8: fix AOT on darwin
Date: Wed, 26 Mar 2025 21:09:11 +0000
Message-ID: <393510.patch.5fe09b442ddf@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/5fe09b442ddf92ebf81c252c934c1d8f3c8ece44
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75bd758a777bdde2c2b6509dba1cfe60e0c7629c)
---
 pkgs/development/compilers/dotnet/vmr.nix | 30 +++++++++++------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 7e24f57cf67c..49146c292d35 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -313,7 +313,6 @@ stdenv.mkDerivation rec {
           src/aspnetcore/Directory.Build.props
       ''
       + ''
-
         # stop passing -sdk without a path
         # stop using xcrun
         # add -module-cache-path to fix swift errors, see sandboxProfile
@@ -323,22 +322,21 @@ stdenv.mkDerivation rec {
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
