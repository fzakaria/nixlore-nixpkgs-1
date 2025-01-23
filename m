From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] dotnet/update.nix: use relative paths in update script
Date: Thu, 23 Jan 2025 11:40:25 +0000
Message-ID: <376083.patch.cf937da98fbb@nixpkgs.nixlore.dev>
In-Reply-To: <376083@nixpkgs.nixlore.dev>
References: <376083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376083/commits/cf937da98fbbda64cbec764c301dbeab06531ed1
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This stops incorrect paths from being used when run in a temporary
worktree by maintainers/scripts/update.nix.
---
 pkgs/development/compilers/dotnet/update.nix | 23 +++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
index 8da082271703..1a8112c3da2c 100644
--- a/pkgs/development/compilers/dotnet/update.nix
+++ b/pkgs/development/compilers/dotnet/update.nix
@@ -40,6 +40,13 @@ let
 
   drv = builtins.unsafeDiscardOutputDependency pkg.drvPath;
 
+  toOutputPath =
+    path:
+    let
+      root = ../../../..;
+    in
+    lib.path.removePrefix root path;
+
 in
 writeScript "update-dotnet-vmr.sh" ''
   #! ${nix}/bin/nix-shell
@@ -135,6 +142,11 @@ writeScript "update-dotnet-vmr.sh" ''
 
       sdkVersion=$(jq -r .tools.dotnet global.json)
 
+      # below needs to be run in nixpkgs because toOutputPath uses relative paths
+      cd -
+
+      cp "$tmp"/release.json "${toOutputPath releaseManifestFile}"
+
       jq --null-input \
           --arg _0 "$tarballHash" \
           --arg _1 "$artifactsUrl" \
@@ -143,15 +155,10 @@ writeScript "update-dotnet-vmr.sh" ''
               "tarballHash": $_0,
               "artifactsUrl": $_1,
               "artifactsHash": $_2,
-          }' > "${toString releaseInfoFile}"
-
-      cp release.json "${toString releaseManifestFile}"
-
-      cd -
+          }' > "${toOutputPath releaseInfoFile}"
 
-      # needs to be run in nixpkgs
-      ${lib.escapeShellArg (toString ./update.sh)} \
-          -o ${lib.escapeShellArg (toString bootstrapSdkFile)} --sdk "$sdkVersion"
+      ${lib.escapeShellArg (toOutputPath ./update.sh)} \
+          -o ${lib.escapeShellArg (toOutputPath bootstrapSdkFile)} --sdk "$sdkVersion"
 
       $(nix-build -A $UPDATE_NIX_ATTR_PATH.fetch-deps --no-out-link)
   )
