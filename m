From: "GGG" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] formula: format file
Date: Sat, 04 Jan 2025 16:17:40 +0000
Message-ID: <370891.patch.01b2f47e2920@nixpkgs.nixlore.dev>
In-Reply-To: <370891@nixpkgs.nixlore.dev>
References: <370891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370891/commits/01b2f47e2920f7f91c84e13bd0847f3ec44250c7
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 59d969cf96b389c2e97c4894836590d8042ace6a)
---
 pkgs/by-name/fo/formula/package.nix | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fo/formula/package.nix b/pkgs/by-name/fo/formula/package.nix
index df3141e0184e..441724118885 100644
--- a/pkgs/by-name/fo/formula/package.nix
+++ b/pkgs/by-name/fo/formula/package.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, buildDotnetModule, dotnetCorePackages, unstableGitUpdater }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildDotnetModule,
+  dotnetCorePackages,
+  unstableGitUpdater,
+}:
 
 buildDotnetModule rec {
   pname = "formula-dotnet";
@@ -15,13 +22,17 @@ buildDotnetModule rec {
   nugetDeps = ./nuget.json;
   projectFile = "Src/CommandLine/CommandLine.csproj";
 
-  postFixup = if stdenv.hostPlatform.isLinux then ''
-    mv $out/bin/CommandLine $out/bin/formula
-  '' else lib.optionalString stdenv.hostPlatform.isDarwin ''
-    makeWrapper ${dotnetCorePackages.runtime_6_0}/bin/dotnet $out/bin/formula \
-      --add-flags "$out/lib/formula-dotnet/CommandLine.dll" \
-      --prefix DYLD_LIBRARY_PATH : $out/lib/formula-dotnet/runtimes/macos/native
-  '';
+  postFixup =
+    if stdenv.hostPlatform.isLinux then
+      ''
+        mv $out/bin/CommandLine $out/bin/formula
+      ''
+    else
+      lib.optionalString stdenv.hostPlatform.isDarwin ''
+        makeWrapper ${dotnetCorePackages.runtime_6_0}/bin/dotnet $out/bin/formula \
+          --add-flags "$out/lib/formula-dotnet/CommandLine.dll" \
+          --prefix DYLD_LIBRARY_PATH : $out/lib/formula-dotnet/runtimes/macos/native
+      '';
 
   passthru.updateScript = unstableGitUpdater { url = meta.homepage; };
 
