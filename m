From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins/playground: remove parser query
Date: Thu, 15 Aug 2024 10:33:43 +0000
Message-ID: <334823.patch.03889f4a4a10@nixpkgs.nixlore.dev>
In-Reply-To: <334823@nixpkgs.nixlore.dev>
References: <334823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334823/commits/03889f4a4a1061c6dfbf4de081045b481c560a71
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The parser is already bundled with nvim-unwrapped, see
pkgs/by-name/ne/neovim-unwrapped/treesitter-parsers.nix
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 08cb334796f2..2a1bbc4069b0 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1347,13 +1347,6 @@
     '';
   };
 
-  playground = super.playground.overrideAttrs {
-    dependencies = with self; [
-      # we need the 'query' grammer to make
-      (nvim-treesitter.withPlugins (p: [ p.query ]))
-    ];
-  };
-
   plenary-nvim = super.plenary-nvim.overrideAttrs {
     postPatch = ''
       sed -Ei lua/plenary/curl.lua \
