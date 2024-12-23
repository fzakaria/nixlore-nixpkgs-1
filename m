From: "GGG" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] dotnetCorePackages.mkNugetDeps: support loading JSON lockfiles
Date: Mon, 23 Dec 2024 22:53:36 +0000
Message-ID: <367765.patch.de32a2ce1ce8@nixpkgs.nixlore.dev>
In-Reply-To: <367765@nixpkgs.nixlore.dev>
References: <367765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367765/commits/de32a2ce1ce8df2b503f2a02c8fe35a05ccd0a20
X-GitHub-Login: Bakan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ea76507abb96c2bdb971b4f7fdadebeea627324)
---
 .../dotnet/make-nuget-deps/default.nix        | 46 +++++++++++--------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
index efc3d07e9777..668ce30404f2 100644
--- a/pkgs/build-support/dotnet/make-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
@@ -1,23 +1,33 @@
-{ symlinkJoin
-, fetchurl
-, stdenvNoCC
-, lib
-, unzip
-, patchNupkgs
-, nugetPackageHook
-, fetchNupkg
+{
+  symlinkJoin,
+  lib,
+  fetchNupkg,
 }:
-lib.makeOverridable(
-  { name
-  , nugetDeps ? import sourceFile
-  , sourceFile ? null
-  , installable ? false
+lib.makeOverridable (
+  {
+    name,
+    nugetDeps ? null,
+    sourceFile ? null,
+    installable ? false,
   }:
   (symlinkJoin {
     name = "${name}-nuget-deps";
-    paths = nugetDeps {
-      fetchNuGet = args: fetchNupkg (args // { inherit installable; });
-    };
-  }) // {
-    inherit sourceFile;
+    paths =
+      let
+        loadDeps =
+          if nugetDeps != null then
+            nugetDeps
+          else if lib.hasSuffix ".nix" sourceFile then
+            assert (lib.isPath sourceFile);
+            import sourceFile
+          else
+            { fetchNuGet }: builtins.map fetchNuGet (lib.importJSON sourceFile);
+      in
+      loadDeps {
+        fetchNuGet = args: fetchNupkg (args // { inherit installable; });
+      };
   })
+  // {
+    inherit sourceFile;
+  }
+)
