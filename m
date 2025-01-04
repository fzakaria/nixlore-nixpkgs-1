From: "GGG" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] formula: simplify postFixup
Date: Sat, 04 Jan 2025 16:17:46 +0000
Message-ID: <370891.patch.8d8fad23abd8@nixpkgs.nixlore.dev>
In-Reply-To: <370891@nixpkgs.nixlore.dev>
References: <370891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370891/commits/8d8fad23abd87360b0022d560c96cbd4d50ee78c
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38a5cfb2fbeca92a7ad46e7f7d119f1ed58440b7)
---
 pkgs/by-name/fo/formula/package.nix         | 20 +++++++++-----------
 pkgs/development/tools/ilspycmd/default.nix |  6 +++---
 2 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/fo/formula/package.nix b/pkgs/by-name/fo/formula/package.nix
index 08fde7877db4..951ae976f468 100644
--- a/pkgs/by-name/fo/formula/package.nix
+++ b/pkgs/by-name/fo/formula/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
@@ -25,16 +25,14 @@ buildDotnetModule (finalAttrs: {
   projectFile = "Src/CommandLine/CommandLine.csproj";
 
   postFixup =
-    if stdenv.hostPlatform.isLinux then
-      ''
-        mv $out/bin/CommandLine $out/bin/formula
-      ''
-    else
-      lib.optionalString stdenv.hostPlatform.isDarwin ''
-        makeWrapper ${dotnetCorePackages.runtime_8_0}/bin/dotnet $out/bin/formula \
-          --add-flags "$out/lib/formula-dotnet/CommandLine.dll" \
-          --prefix DYLD_LIBRARY_PATH : $out/lib/formula-dotnet/runtimes/macos/native
-      '';
+    lib.optionalString stdenvNoCC.isLinux ''
+      mv $out/bin/CommandLine $out/bin/formula
+    ''
+    + lib.optionalString stdenvNoCC.isDarwin ''
+      makeWrapper ${dotnetCorePackages.runtime_8_0}/bin/dotnet $out/bin/formula \
+        --add-flags "$out/lib/formula-dotnet/CommandLine.dll" \
+        --prefix DYLD_LIBRARY_PATH : $out/lib/formula-dotnet/runtimes/macos/native
+    '';
 
   passthru.updateScript = unstableGitUpdater { url = finalAttrs.meta.homepage; };
 
diff --git a/pkgs/development/tools/ilspycmd/default.nix b/pkgs/development/tools/ilspycmd/default.nix
index 099345427f3e..61918c6b7a95 100644
--- a/pkgs/development/tools/ilspycmd/default.nix
+++ b/pkgs/development/tools/ilspycmd/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
@@ -23,13 +23,13 @@ buildDotnetModule (finalAttrs: rec {
     [
       powershell
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals (stdenvNoCC.hostPlatform.isDarwin && stdenvNoCC.hostPlatform.isAarch64) [
       autoSignDarwinBinariesHook
     ];
 
   # https://github.com/NixOS/nixpkgs/issues/38991
   # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
-  env.LOCALE_ARCHIVE = lib.optionalString stdenv.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";
+  env.LOCALE_ARCHIVE = lib.optionalString stdenvNoCC.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
 
