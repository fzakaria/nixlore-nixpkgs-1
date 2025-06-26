From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.avante-nvim: works out of the box
Date: Thu, 26 Jun 2025 22:24:48 +0000
Message-ID: <420358.patch.6a3baf7ba123@nixpkgs.nixlore.dev>
In-Reply-To: <420358@nixpkgs.nixlore.dev>
References: <420358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420358/commits/6a3baf7ba12300384587bc81bb1e0bbb5d2951c0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a9491d4d7915ae5fbf95ffb03477b3162473a9f7)
Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../vim/plugins/non-generated/avante-nvim/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
index 0436152359dd..4198b70011d3 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
@@ -65,10 +65,10 @@ vimUtils.buildVimPlugin {
     in
     ''
       mkdir -p $out/build
-      ln -s ${avante-nvim-lib}/lib/libavante_repo_map${ext} $out/build/avante_repo_map${ext}
-      ln -s ${avante-nvim-lib}/lib/libavante_templates${ext} $out/build/avante_templates${ext}
-      ln -s ${avante-nvim-lib}/lib/libavante_tokenizers${ext} $out/build/avante_tokenizers${ext}
-      ln -s ${avante-nvim-lib}/lib/libavante_html2md${ext} $out/build/avante_html2md${ext}
+      ln -s ${avante-nvim-lib}/lib/libavante_repo_map${ext} $out/lua/avante_repo_map.so
+      ln -s ${avante-nvim-lib}/lib/libavante_templates${ext} $out/lua/avante_templates.so
+      ln -s ${avante-nvim-lib}/lib/libavante_tokenizers${ext} $out/lua/avante_tokenizers.so
+      ln -s ${avante-nvim-lib}/lib/libavante_html2md${ext} $out/lua/avante_html2md.so
     '';
 
   passthru = {
