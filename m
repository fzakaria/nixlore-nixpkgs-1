From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/36] add-nuget-deps: expose fetch derivation as passthru.fetch-drv
Date: Fri, 23 Aug 2024 17:54:56 +0000
Message-ID: <336824.patch.206693180f4a@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/206693180f4a5343f9c0e511fd201c6031c62d43
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/dotnet/add-nuget-deps/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
index 4b1342180ab9..8b06a1e606f5 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
@@ -42,8 +42,8 @@ attrs
     // {
       nugetDeps = deps;
     }
-    // lib.optionalAttrs (nugetDeps == null || lib.isPath nugetDeps) {
-      fetch-deps =
+    // lib.optionalAttrs (nugetDeps == null || lib.isPath nugetDeps) rec {
+      fetch-drv =
         let
           pkg' = finalPackage.overrideAttrs (old: {
             buildInputs = attrs.buildInputs or [ ];
@@ -56,10 +56,11 @@ attrs
             dontFixup = true;
             doDist = false;
           });
-
-          pkg'' = pkg'.overrideAttrs overrideFetchAttrs;
-
-          drv = builtins.unsafeDiscardOutputDependency pkg''.drvPath;
+        in
+        pkg'.overrideAttrs overrideFetchAttrs;
+      fetch-deps =
+        let
+          drv = builtins.unsafeDiscardOutputDependency fetch-drv.drvPath;
 
           innerScript = substituteAll {
             src = ./fetch-deps.sh;
