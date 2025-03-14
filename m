From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piston-cli: modernize
Date: Fri, 14 Mar 2025 13:51:20 +0000
Message-ID: <389827.patch.fb2a9622a16c@nixpkgs.nixlore.dev>
In-Reply-To: <389827@nixpkgs.nixlore.dev>
References: <389827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389827/commits/fb2a9622a16c4295b6e6d491ff16bf423b22d6db
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pi/piston-cli/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pi/piston-cli/package.nix b/pkgs/by-name/pi/piston-cli/package.nix
index 3039279a3e64..53333b71ae74 100644
--- a/pkgs/by-name/pi/piston-cli/package.nix
+++ b/pkgs/by-name/pi/piston-cli/package.nix
@@ -3,7 +3,7 @@
   python3Packages,
   fetchFromGitHub,
   versionCheckHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -18,9 +18,7 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-5S+1YGoPMprWnlsTGGPHtlQT974TsFgct3jVPngTT1k=";
   };
 
-  build-system = [
-    python3Packages.poetry-core
-  ];
+  build-system = [ python3Packages.poetry-core ];
 
   dependencies = with python3Packages; [
     appdirs
@@ -48,16 +46,17 @@ python3Packages.buildPythonApplication rec {
   ];
 
   nativeCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = [ "--version" ];
   versionCheckProgram = "${placeholder "out"}/bin/piston";
+  doInstallCheck = true;
 
   pythonImportsCheck = [ "piston" ];
 
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Piston api tool";
     homepage = "https://github.com/Shivansh-007/piston-cli";
+    changelog = "https://github.com/Shivansh-007/piston-cli/releases/tag/v${version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
