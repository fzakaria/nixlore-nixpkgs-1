From: "Hans Kristian Eiken" <hans@eikjen.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update vim.nix
Date: Sat, 03 May 2025 20:01:33 +0000
Message-ID: <403998.patch.540f8ca9e052@nixpkgs.nixlore.dev>
In-Reply-To: <403998@nixpkgs.nixlore.dev>
References: <403998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403998/commits/540f8ca9e052a16556f5b8cfb133e06c4464675b
X-GitHub-Login: hkeiken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using
programs.vim.package = vim-full;
does not work, but using
programs.vim.package = pkgs.vim-full;
does work. This should be the example.
---
 nixos/modules/programs/vim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
index c84f966eb3a7..6d43c4d077c0 100644
--- a/nixos/modules/programs/vim.nix
+++ b/nixos/modules/programs/vim.nix
@@ -14,7 +14,7 @@ in
 
     defaultEditor = lib.mkEnableOption "vim as the default editor";
 
-    package = lib.mkPackageOption pkgs "vim" { example = "vim-full"; };
+    package = lib.mkPackageOption pkgs "vim" { example = "pkgs.vim-full"; };
   };
 
   # TODO: convert it into assert after 24.11 release
