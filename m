From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] vimPlugins.bitbake-vim: remove updateScript
Date: Mon, 21 Apr 2025 05:19:20 +0000
Message-ID: <400460.patch.bfe3401e1a91@nixpkgs.nixlore.dev>
In-Reply-To: <400460@nixpkgs.nixlore.dev>
References: <400460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400460/commits/bfe3401e1a91e741d846b0ebf410161950d3e2dc
X-GitHub-Login: armadilloT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/bitbake-vim/default.nix     | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
index 1527c7596cbf..f43b0557c4d8 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
@@ -1,7 +1,6 @@
 {
   vimUtils,
   fetchFromGitHub,
-  nix-update-script,
 }:
 vimUtils.buildVimPlugin rec {
   pname = "bitbake-vim";
@@ -19,11 +18,4 @@ vimUtils.buildVimPlugin rec {
   sourceRoot = "source/contrib/vim";
 
   meta.homepage = "https://github.com/openembedded/bitbake/";
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "^(\\d+\\.\\d+\\.\\d+)$"
-    ];
-  };
 }
