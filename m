From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.sniprun: use replaceVars intead of substituteAll
Date: Mon, 10 Mar 2025 17:09:11 +0000
Message-ID: <388753.patch.83201a86a1be@nixpkgs.nixlore.dev>
In-Reply-To: <388753@nixpkgs.nixlore.dev>
References: <388753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388753/commits/83201a86a1be16a84e46f9a383c61a07ef706200
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/sniprun/default.nix    | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
index 4594b378744a..566e22c88a93 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
@@ -14,7 +14,7 @@
 
   # sniprun
   vimUtils,
-  substituteAll,
+  replaceVars,
   nix-update-script,
 }:
 let
@@ -58,8 +58,7 @@ vimUtils.buildVimPlugin {
   inherit version src;
 
   patches = [
-    (substituteAll {
-      src = ./fix-paths.patch;
+    (replaceVars ./fix-paths.patch {
       sniprun = lib.getExe sniprun-bin;
     })
   ];
