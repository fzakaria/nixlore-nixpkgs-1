From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] buildDartApplication: fix cross compiling
Date: Fri, 10 May 2024 16:19:46 +0000
Message-ID: <310630.patch.4a8348b85f48@nixpkgs.nixlore.dev>
In-Reply-To: <310630@nixpkgs.nixlore.dev>
References: <310630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310630/commits/4a8348b85f48ed965c1826e765ef29134837c24d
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
