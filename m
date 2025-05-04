From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wrapNeovimUnstable: do not generate empty init.vim file
Date: Sun, 04 May 2025 07:15:10 +0000
Message-ID: <404061.patch.264855146ce6@nixpkgs.nixlore.dev>
In-Reply-To: <404061@nixpkgs.nixlore.dev>
References: <404061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404061/commits/264855146ce619d73fb422b757fa66a937b4a556
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The concatStringsSep function will always return a string so the check
was actually wrong.
---
 pkgs/applications/editors/neovim/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 97c7409404b6..d3bc6f347081 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -119,7 +119,7 @@ let
           ''
             ${luaRcContent}
           ''
-          + lib.optionalString (neovimRcContent' != null) ''
+          + lib.optionalString (neovimRcContent' != "") ''
             vim.cmd.source "${writeText "init.vim" neovimRcContent'}"
           ''
           + lib.concatStringsSep "\n" luaPluginRC;
