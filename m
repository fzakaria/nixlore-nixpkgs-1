From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] vimPlugins.nvim-treesitter: allow norg failure in check
Date: Tue, 17 Jun 2025 13:54:26 +0000
Message-ID: <417546.patch.f66b0bb64343@nixpkgs.nixlore.dev>
In-Reply-To: <417546@nixpkgs.nixlore.dev>
References: <417546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417546/commits/f66b0bb64343b24308b6c2e2aeed63ea69bd5ee6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed in https://github.com/NixOS/nixpkgs/pull/408464

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../editors/vim/plugins/nvim-treesitter/overrides.nix            | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index a71f6faa5e4b..515107aa923e 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -95,6 +95,7 @@ in
             touch $out
             export HOME=$(mktemp -d)
             ln -s ${withAllGrammars}/CONTRIBUTING.md .
+            export ALLOWED_INSTALLATION_FAILURES=norg
 
             nvim --headless "+luafile ${withAllGrammars}/scripts/check-queries.lua" | tee log
 
