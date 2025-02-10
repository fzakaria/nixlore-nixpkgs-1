From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins.vim-stationeers-ic10-syntax: fix update script
Date: Mon, 10 Feb 2025 23:20:17 +0000
Message-ID: <381017.patch.8383c72f6bab@nixpkgs.nixlore.dev>
In-Reply-To: <381017@nixpkgs.nixlore.dev>
References: <381017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381017/commits/8383c72f6bab0facb28e7e1f7569b073a68d9d56
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../non-generated/vim-stationeers-ic10-syntax/default.nix   | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix
index d6818ed03173..e78ad5e630f9 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix
@@ -6,7 +6,7 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "vim-ic10";
-  version = "unstable-2025-01-08";
+  version = "0-unstable-2025-01-08";
 
   src = fetchFromGitLab {
     owner = "LittleMorph";
@@ -15,7 +15,9 @@ vimUtils.buildVimPlugin {
     hash = "sha256-4Q1JiDA7PBUWNBNfCIZC6nImhe2FJzOqrslHazAOs18=";
   };
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
 
   meta = {
     description = "Stationeers IC10 syntax highlighting for Vim";
