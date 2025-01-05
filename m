From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] termshot: add versionCheckHook
Date: Sun, 05 Jan 2025 02:46:49 +0000
Message-ID: <371044.patch.0a5f59e7c4a5@nixpkgs.nixlore.dev>
In-Reply-To: <371044@nixpkgs.nixlore.dev>
References: <371044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371044/commits/0a5f59e7c4a5f71a1802b324c5dab81eb16727fb
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termshot/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/te/termshot/package.nix b/pkgs/by-name/te/termshot/package.nix
index e2d3e3038b89..0f3228a53efa 100644
--- a/pkgs/by-name/te/termshot/package.nix
+++ b/pkgs/by-name/te/termshot/package.nix
@@ -2,8 +2,7 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  testers,
-  termshot,
+  versionCheckHook,
   nix-update-script,
 }:
 buildGoModule rec {
@@ -27,10 +26,11 @@ buildGoModule rec {
 
   checkFlags = [ "-skip=^TestPtexec$" ];
 
-  passthru = {
-    tests.version = testers.testVersion { package = termshot; };
-    updateScript = nix-update-script { };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Creates screenshots based on terminal command output";
