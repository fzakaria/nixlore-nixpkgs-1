From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vscode-runner: add update script
Date: Sun, 28 Jul 2024 14:18:24 +0000
Message-ID: <330659.patch.f25af9ffbdc2@nixpkgs.nixlore.dev>
In-Reply-To: <330659@nixpkgs.nixlore.dev>
References: <330659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330659/commits/f25af9ffbdc23331d24d2eae20f7588ea584a8d2
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-runner/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vs/vscode-runner/package.nix b/pkgs/by-name/vs/vscode-runner/package.nix
index 2ab44d8c26bc..795235a673f7 100644
--- a/pkgs/by-name/vs/vscode-runner/package.nix
+++ b/pkgs/by-name/vs/vscode-runner/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildDartApplication,
   kdePackages,
+  nix-update-script,
 }:
 
 let
@@ -39,6 +40,8 @@ buildDartApplication {
       $out/share/krunner/dbusplugins/plasma-runner-vscode_runner.desktop
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "KRunner plugin for quickly opening recent VSCode workspaces";
     homepage = "https://github.com/Merrit/vscode-runner";
