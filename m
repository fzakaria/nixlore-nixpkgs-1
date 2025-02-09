From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.neotest: fix
Date: Sun, 09 Feb 2025 16:07:11 +0000
Message-ID: <380660.patch.6c453a9d51e7@nixpkgs.nixlore.dev>
In-Reply-To: <380660@nixpkgs.nixlore.dev>
References: <380660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380660/commits/6c453a9d51e7d609c89947774a05cf2f36137ab1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked broken for some reason.
---
 pkgs/development/lua-modules/overrides.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 180d955528d7..0f581254e7b2 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -571,9 +571,6 @@ in
       final.nlua final.busted neovim-unwrapped
     ];
 
-    # stick to neovim's lua version else loading shared libraries fail
-    meta = oa.meta // { broken = !isLua51; };
-
     checkPhase = ''
       runHook preCheck
       export HOME=$(mktemp -d)
