From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Thu, 08 May 2025 15:17:30 +0000
Message-ID: <405282.patch.70619b3b2988@nixpkgs.nixlore.dev>
In-Reply-To: <405282@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282/commits/70619b3b2988e58a34d057bdd15d914bc7bfb18c
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index b40a3e9be4f2..a91c54eb8a24 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -11,7 +11,7 @@
   recurseIntoAttrs,
   generateSplicesForMkScope,
   makeScopeWithSplicing',
-  stdenvNoCC,
+  writeScriptBin,
 }:
 
 let
@@ -70,6 +70,11 @@ let
       // {
         inherit callPackage fetchNupkg buildDotnetSdk;
 
+        generate-dotnet-sdk = writeScriptBin "generate-dotnet-sdk" (
+          # Don't include current nixpkgs in the exposed version. We want to make the script runnable without nixpkgs repo.
+          builtins.replaceStrings [ " -I nixpkgs=./." ] [ "" ] (builtins.readFile ./update.sh)
+        );
+
         # Convert a "stdenv.hostPlatform.system" to a dotnet RID
         systemToDotnetRid =
           system: runtimeIdentifierMap.${system} or (throw "unsupported platform ${system}");
