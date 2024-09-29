From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins.markview-nvim: remove nvim-web-devicons dependency
Date: Sun, 29 Sep 2024 15:15:35 +0000
Message-ID: <345310.patch.015edd788c74@nixpkgs.nixlore.dev>
In-Reply-To: <345310@nixpkgs.nixlore.dev>
References: <345310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345310/commits/015edd788c74ca7ae27bc088831b647ca6343a0b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be a hard dependency and is causing issues downstream.
https://github.com/nix-community/nixvim/issues/2339
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 3d2d9f05881a..558cb20c40e3 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1131,10 +1131,6 @@ in
       '';
     };
 
-  markview-nvim = super.markview-nvim.overrideAttrs {
-    dependencies = with self; [ nvim-web-devicons ];
-  };
-
   mason-lspconfig-nvim = super.mason-lspconfig-nvim.overrideAttrs {
     dependencies = with self; [ mason-nvim nvim-lspconfig ];
   };
