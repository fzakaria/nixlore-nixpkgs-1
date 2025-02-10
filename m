From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.cmp-async-path: fix updateScript
Date: Mon, 10 Feb 2025 23:20:19 +0000
Message-ID: <381017.patch.a228e8cb8266@nixpkgs.nixlore.dev>
In-Reply-To: <381017@nixpkgs.nixlore.dev>
References: <381017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381017/commits/a228e8cb8266efbdac72544853f8f67be98527a6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/cmp-async-path/default.nix    | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
index 059e9c1733f3..2f5c42d5af2b 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
@@ -7,7 +7,7 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "cmp-async-path";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
@@ -19,7 +19,9 @@ vimUtils.buildVimPlugin {
 
   checkInputs = [ vimPlugins.nvim-cmp ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
 
   meta = {
     description = "Nvim-cmp source for filesystem paths with async processing";
