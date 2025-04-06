From: "Khanh Duong" <dqkqdlot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.cord-nvim: cannot get `cord-server` executable path
Date: Sun, 06 Apr 2025 08:39:56 +0000
Message-ID: <396513.patch.e1acb3b1f1a8@nixpkgs.nixlore.dev>
In-Reply-To: <396513@nixpkgs.nixlore.dev>
References: <396513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396513/commits/e1acb3b1f1a81ac3258591922b73c6052d0dff29
X-GitHub-Login: dqkqd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/cord-nvim/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
index 7b48ef9f427d..ac7cf589c82d 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
@@ -51,7 +51,7 @@ vimUtils.buildVimPlugin {
     substituteInPlace lua/cord/server/fs/init.lua \
       --replace-fail \
         "or M.get_data_path()" \
-        "'${cord-server}'"
+        "or '${cord-server}'"
   '';
 
   passthru = {
