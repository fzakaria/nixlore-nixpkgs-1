From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim: disable ruby by default
Date: Thu, 28 Nov 2024 11:26:01 +0000
Message-ID: <359822.patch.7b60fc781a6c@nixpkgs.nixlore.dev>
In-Reply-To: <359822@nixpkgs.nixlore.dev>
References: <359822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359822/commits/7b60fc781a6c06f93771373edb6f17783a3752be
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the ecosystem, I don't see many ruby plugins that would
justify having ruby enabled by default.
---
 pkgs/applications/editors/neovim/utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 946619698dbc..40f638076447 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -90,7 +90,7 @@ let
     /* the function you would have passed to lua.withPackages */
     , extraLuaPackages ? (_: [])
     , withNodeJs ? false
-    , withRuby ? true
+    , withRuby ? false
     , vimAlias ? false
     , viAlias ? false
     , configure ? {}
