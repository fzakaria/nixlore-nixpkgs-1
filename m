From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qownnotes: add update script
Date: Tue, 28 Jan 2025 20:50:10 +0000
Message-ID: <377623.patch.54ddab9dff91@nixpkgs.nixlore.dev>
In-Reply-To: <377623@nixpkgs.nixlore.dev>
References: <377623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377623/commits/54ddab9dff910352aee24d2116279169aa48de43
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qownnotes/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/qo/qownnotes/package.nix b/pkgs/by-name/qo/qownnotes/package.nix
index 668e16a0139f..eedc69cf2453 100644
--- a/pkgs/by-name/qo/qownnotes/package.nix
+++ b/pkgs/by-name/qo/qownnotes/package.nix
@@ -10,6 +10,8 @@
   nixosTests,
   installShellFiles,
   xvfb-run,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 let
@@ -79,6 +81,16 @@ stdenv.mkDerivation {
   # Tests QOwnNotes using the NixOS module by launching xterm:
   passthru.tests.basic-nixos-module-functionality = nixosTests.qownnotes;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Plain-text file notepad and todo-list manager with markdown support and Nextcloud/ownCloud integration";
     homepage = "https://www.qownnotes.org/";
