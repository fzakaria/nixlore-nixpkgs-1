From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "vimPlugins.lualine-nvim: add nvim-web-devicons dependency"
Date: Thu, 29 Aug 2024 11:40:39 +0000
Message-ID: <338164.patch.7d2defc583b7@nixpkgs.nixlore.dev>
In-Reply-To: <338164@nixpkgs.nixlore.dev>
References: <338164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338164/commits/7d2defc583b7a14aec61c22776f7e94cffe08f6a
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7bbb7d34a1912e67dd249ef099a175c0b071e5f3 @
https://github.com/NixOS/nixpkgs/pull/337579

The premise that the docs shows this as a requirement is incorrect. The
docs state that it is optional saying

> " If you want to have icons in your statusline choose one of these

*If* is the keyword here.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 9a0d63d42db6..fe85fcf4b567 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1004,10 +1004,6 @@
     dependencies = with self; [ plenary-nvim ];
   };
 
-  lualine-nvim = super.lualine-nvim.overrideAttrs {
-    dependencies = with self; [ nvim-web-devicons ];
-  };
-
   luasnip = super.luasnip.overrideAttrs {
     dependencies = with self; [ luaPackages.jsregexp ];
   };
