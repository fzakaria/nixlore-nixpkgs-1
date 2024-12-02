From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab: use nix-update-script
Date: Mon, 02 Dec 2024 05:19:56 +0000
Message-ID: <360977.patch.47d6eb1cb046@nixpkgs.nixlore.dev>
In-Reply-To: <360977@nixpkgs.nixlore.dev>
References: <360977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360977/commits/47d6eb1cb046ed6de90e29a0f3031bdbd0e9bd61
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 767dcfa4a162..a199535c40e3 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   installShellFiles,
   stdenv,
+  nix-update-script,
 }:
 
 buildGo123Module rec {
@@ -43,6 +44,8 @@ buildGo123Module rec {
       --zsh <($out/bin/glab completion -s zsh)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "GitLab CLI tool bringing GitLab to your command line";
     license = lib.licenses.mit;
