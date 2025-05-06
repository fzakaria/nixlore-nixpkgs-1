From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-dbee: fix update script
Date: Tue, 06 May 2025 07:47:23 +0000
Message-ID: <404578.patch.a190ba0c1eac@nixpkgs.nixlore.dev>
In-Reply-To: <404578@nixpkgs.nixlore.dev>
References: <404578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404578/commits/a190ba0c1eacb63c55dfd963873dd68525a0a05d
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixpkgs-update-logs.nix-community.org/vimPlugins.nvim-dbee/2025-05-05.log
---
 .../editors/vim/plugins/non-generated/nvim-dbee/default.nix  | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
index f9a58eddbf33..90f8aabb2a82 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
@@ -21,7 +21,8 @@ let
     pname = "dbee-bin";
     inherit version;
 
-    src = "${src}/dbee";
+    inherit src;
+    sourceRoot = "${src.name}/dbee";
 
     vendorHash = "sha256-U/3WZJ/+Bm0ghjeNUILsnlZnjIwk3ySaX3Rd4L9Z62A=";
     buildInputs = [
@@ -51,7 +52,7 @@ vimUtils.buildVimPlugin {
 
   passthru = {
     updateScript = nix-update-script {
-      attrPath = "vimPlugins.nvim-dbee.dbee-lib";
+      attrPath = "vimPlugins.nvim-dbee.dbee-bin";
     };
 
     # needed for the update script
