From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] neovim.tests.can_require_transitive_deps: fix running
Date: Sun, 22 Sep 2024 17:44:19 +0000
Message-ID: <343769.patch.e9e4cd93917d@nixpkgs.nixlore.dev>
In-Reply-To: <343769@nixpkgs.nixlore.dev>
References: <343769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343769/commits/e9e4cd93917d58a954a36fa5eb084fc34d3a88a8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it would hang without ever exiting neovim
---
 pkgs/applications/editors/neovim/tests/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index 15a2711015d2..dfb5ed94c5f3 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -302,7 +302,7 @@ rec {
     runTest nvim-with-luasnip ''
     export HOME=$TMPDIR
     cat ${nvim-with-luasnip}/bin/nvim
-    ${nvim-with-luasnip}/bin/nvim -i NONE --cmd "lua require'jsregexp'" -e
+    ${nvim-with-luasnip}/bin/nvim -i NONE --cmd "lua require'jsregexp'" -e +quitall!
   '';
 
 })
