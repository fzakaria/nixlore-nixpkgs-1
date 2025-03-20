From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] dotnet: clear $HOME when calling --info or --version
Date: Thu, 20 Mar 2025 12:42:30 +0000
Message-ID: <391557.patch.5aa21e55bb6b@nixpkgs.nixlore.dev>
In-Reply-To: <391557@nixpkgs.nixlore.dev>
References: <391557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391557/commits/5aa21e55bb6b7ba5d3a1e38236a2880cbaeaa7ff
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dotnet/sdk/pull/46349
---
 pkgs/development/compilers/dotnet/vmr.nix     |  3 ++-
 pkgs/development/compilers/dotnet/wrapper.nix | 14 +++++---------
 2 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 1dde990c509e..f7f42bfad9ad 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -156,7 +156,8 @@ stdenv.mkDerivation rec {
   postPatch =
     ''
       # set the sdk version in global.json to match the bootstrap sdk
-      jq '(.tools.dotnet=$dotnet)' global.json --arg dotnet "$(${bootstrapSdk}/bin/dotnet --version)" > global.json~
+      sdk_version=$(HOME=$(mktemp -d) ${bootstrapSdk}/bin/dotnet --version)
+      jq '(.tools.dotnet=$dotnet)' global.json --arg dotnet "$sdk_version" > global.json~
       mv global.json{~,}
 
       patchShebangs $(find -name \*.sh -type f -executable)
diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 2ac14b665fea..655bd017a782 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -76,7 +76,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   installCheckPhase = ''
     runHook preInstallCheck
-    $out/bin/dotnet --info
+    HOME=$(mktemp -d) $out/bin/dotnet --info
     runHook postInstallCheck
   '';
 
@@ -282,14 +282,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       in
       unwrapped.passthru.tests or { }
       // {
-        version = testers.testVersion (
-          {
-            package = finalAttrs.finalPackage;
-          }
-          // lib.optionalAttrs (type != "sdk") {
-            command = "dotnet --info";
-          }
-        );
+        version = testers.testVersion {
+          package = finalAttrs.finalPackage;
+          command = "HOME=$(mktemp -d) dotnet " + (if type == "sdk" then "--version" else "--info");
+        };
       }
       // lib.optionalAttrs (type == "sdk") ({
         console = lib.recurseIntoAttrs {
