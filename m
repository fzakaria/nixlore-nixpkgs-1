From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] neovim: update desktop file name for 0.13.0
Date: Wed, 09 Dec 2026 18:48:48 +0000
Message-ID: <599971.patch.37df0fecb32d@nixpkgs.nixlore.dev>
In-Reply-To: <599971@nixpkgs.nixlore.dev>
References: <599971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599971/commits/37df0fecb32d6271cee2dca18d3a0431f681404c
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209184848.tecjZS6ZuO3-hucqSRC2LqnCccQWaUYylO-20_dwx2Q@z>

Neovim 0.13.0 renamed runtime/nvim.desktop to
runtime/org.neovim.nvim.desktop, update the wrapper and the
xdg.mime example accordingly.

https://github.com/neovim/neovim/commit/87c3d519aa1fe21dcaa5c978180701ecdb5bdda7
---
 nixos/modules/config/xdg/mime.nix            | 2 +-
 pkgs/applications/editors/neovim/wrapper.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
index 59d62a32010b..db2fac901cb1 100644
--- a/nixos/modules/config/xdg/mime.nix
+++ b/nixos/modules/config/xdg/mime.nix
@@ -33,7 +33,7 @@ in
       example = {
         "application/pdf" = "firefox.desktop";
         "text/*" = [
-          "nvim.desktop"
+          "org.neovim.nvim.desktop"
           "codium.desktop"
         ];
       };
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 71b7066367de..9c66c701a6f3 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -375,8 +375,8 @@ let
         # extra actions upon
         postBuild =
           lib.optionalString stdenv.hostPlatform.isLinux ''
-            rm $out/share/applications/nvim.desktop
-            substitute ${neovim-unwrapped}/share/applications/nvim.desktop $out/share/applications/nvim.desktop \
+            rm $out/share/applications/org.neovim.nvim.desktop
+            substitute ${neovim-unwrapped}/share/applications/org.neovim.nvim.desktop $out/share/applications/org.neovim.nvim.desktop \
               --replace-warn 'Name=Neovim' 'Name=Neovim wrapper'
           ''
           + lib.optionalString finalAttrs.vimAlias ''
