From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cli-tips: fix update script
Date: Thu, 19 Dec 2024 18:02:16 +0000
Message-ID: <366603.patch.8d9c885a454b@nixpkgs.nixlore.dev>
In-Reply-To: <366603@nixpkgs.nixlore.dev>
References: <366603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366603/commits/8d9c885a454b173d2706bab8a0677c66ca1b75fc
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cli-tips/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cli-tips/package.nix b/pkgs/by-name/cl/cli-tips/package.nix
index 099d281abec0..3e8c9dbcaceb 100644
--- a/pkgs/by-name/cl/cli-tips/package.nix
+++ b/pkgs/by-name/cl/cli-tips/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  bash,
   makeWrapper,
   nix-update-script,
 }:
@@ -37,7 +36,9 @@ stdenvNoCC.mkDerivation {
       --set TIPS_FOLDER "$out/share/translations"
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
 
   meta = {
     description = "CLI tool that provides useful tips and commands for Linux users";
