From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lualine-nvim: add nvim-web-devicons dependency
Date: Mon, 26 Aug 2024 22:48:04 +0000
Message-ID: <337579.patch.7bbb7d34a191@nixpkgs.nixlore.dev>
In-Reply-To: <337579@nixpkgs.nixlore.dev>
References: <337579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337579/commits/7bbb7d34a1912e67dd249ef099a175c0b071e5f3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Listed as a requirement on their documentation
https://github.com/nvim-lualine/lualine.nvim
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index fe85fcf4b567..9a0d63d42db6 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1004,6 +1004,10 @@
     dependencies = with self; [ plenary-nvim ];
   };
 
+  lualine-nvim = super.lualine-nvim.overrideAttrs {
+    dependencies = with self; [ nvim-web-devicons ];
+  };
+
   luasnip = super.luasnip.overrideAttrs {
     dependencies = with self; [ luaPackages.jsregexp ];
   };
