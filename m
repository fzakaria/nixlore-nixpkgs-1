From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode: add aarch64-darwin support
Date: Fri, 11 Dec 2026 18:17:59 +0000
Message-ID: <600942.patch.1b59a4226bec@nixpkgs.nixlore.dev>
In-Reply-To: <600942@nixpkgs.nixlore.dev>
References: <600942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600942/commits/1b59a4226bec2403ea83d345bbfc623ad5fa7c2c
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/re/renode/package.nix | 33 +++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
index 3297c2162b10..2008f8dad30e 100644
--- a/pkgs/by-name/re/renode/package.nix
+++ b/pkgs/by-name/re/renode/package.nix
@@ -5,7 +5,6 @@
   dotnetCorePackages,
   fetchFromGitHub,
   fetchpatch,
-  gcc,
   glibcLocalesUtf8,
   gtk3-x11,
   gtk3,
@@ -23,8 +22,7 @@ let
     else
       throw "renode: unsupported host architecture ${stdenv.hostPlatform.system}";
   rid = dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system;
-  llvmDisasLib =
-    if stdenv.hostPlatform.isAarch64 then "libllvm-disas-aarch64.so" else "libllvm-disas.so";
+  llvmDisasLib = "libllvm-disas${lib.optionalString stdenv.hostPlatform.isAarch64 "-aarch64"}${stdenv.hostPlatform.extensions.sharedLibrary}";
 
   targetFramework = "net10.0";
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
@@ -87,7 +85,7 @@ buildDotnetModule (finalAttrs: {
 
   disallowedReferences = [
     cmake
-    gcc
+    stdenv.cc
     dotnet-sdk
   ];
 
@@ -133,12 +131,13 @@ buildDotnetModule (finalAttrs: {
     patchShebangs build.sh tools/
   '';
 
+  # buildDotnetModule uses stdenvNoCC, so the C compiler for tlib has to be added explicitly
   nativeBuildInputs = [
     cmake
-    gcc
+    stdenv.cc
   ];
 
-  runtimeDeps = [
+  runtimeDeps = lib.optionals stdenv.hostPlatform.isLinux [
     gtk3
   ];
 
@@ -205,18 +204,31 @@ buildDotnetModule (finalAttrs: {
 
     rm -rf output
     find . -type d \( -name bin -o -name obj \) -prune -exec rm -rf {} +
+
+    # The source tree clashes with the publish output on case-insensitive file
+    # systems (macOS): `lib/` vs IronPython's `Lib/` is merged, and the `renode`
+    # dev launcher (which expects output/bin/Release) would replace the `Renode` apphost.
+    rm renode
+    mkdir -p $out/lib/renode/lib
+    cp -r lib/. $out/lib/renode/lib/
+    rm -rf lib
+
     mv * .renode-root $out/lib/renode
 
     makeWrapper "$out/lib/renode/renode-test" "$out/bin/renode-test" \
       --prefix PATH : "$out/lib/renode:${lib.makeBinPath [ dotnet-runtime ]}" \
-      --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
-      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk3-x11 ]}" \
       --prefix PYTHONPATH : "${pythonLibs}" \
-      --set LOCALE_ARCHIVE "${glibcLocalesUtf8}/lib/locale/locale-archive"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
+    --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk3-x11 ]}" \
+    --set LOCALE_ARCHIVE "${glibcLocalesUtf8}/lib/locale/locale-archive"
   '';
 
   postFixup = ''
-    mv $out/bin/Renode $out/bin/renode
+    # two steps, as `Renode` and `renode` are the same file on case-insensitive file systems
+    mv $out/bin/Renode $out/bin/renode.tmp
+    mv $out/bin/renode.tmp $out/bin/renode
   '';
 
   executables = [ "Renode" ];
@@ -236,6 +248,7 @@ buildDotnetModule (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "aarch64-darwin"
     ];
   };
 })
