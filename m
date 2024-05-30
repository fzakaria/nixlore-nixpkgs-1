From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildDartApplication: fix cross compiling
Date: Thu, 30 May 2024 21:45:17 +0000
Message-ID: <316001.patch.7989d99ef220@nixpkgs.nixlore.dev>
In-Reply-To: <316001@nixpkgs.nixlore.dev>
References: <316001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316001/commits/7989d99ef220f63fc3a2e9a55ac7dfd07cebf757
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/build-dart-application/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index c99b8bbf325e..5b623419ca85 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -4,7 +4,7 @@
 , runCommand
 , writeText
 , pub2nix
-, dartHooks
+, buildPackages
 , makeWrapper
 , dart
 , nodejs
@@ -80,7 +80,7 @@ let
     extraSetupCommands = extraPackageConfigSetup;
   };
 
-  inherit (dartHooks.override { inherit dart; }) dartConfigHook dartBuildHook dartInstallHook dartFixupHook;
+  inherit (buildPackages.dartHooks.override { inherit dart; }) dartConfigHook dartBuildHook dartInstallHook dartFixupHook;
 
   baseDerivation = stdenv.mkDerivation (finalAttrs: (builtins.removeAttrs args [ "gitHashes" "sdkSourceBuilders" "pubspecLock" "customSourceBuilders" ]) // {
     inherit pubspecLockFile packageConfig sdkSetupScript
