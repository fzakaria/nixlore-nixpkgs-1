From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] luaPackages.haskell-tools-nvim: refactor checkPhase
Date: Sun, 17 Nov 2024 15:27:19 +0000
Message-ID: <356736.patch.03182578a4a1@nixpkgs.nixlore.dev>
In-Reply-To: <356736@nixpkgs.nixlore.dev>
References: <356736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356736/commits/03182578a4a102acea85483b69a50a8848948701
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move checkInputs into custom checkPhase so they propogate to vim plugin.
---
 pkgs/development/lua-modules/overrides.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 9c753d6ff37d..c202f92a2192 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -575,11 +575,10 @@ in
 
   haskell-tools-nvim  = prev.haskell-tools-nvim.overrideAttrs(oa: {
     doCheck = lua.luaversion == "5.1";
-    nativeCheckInputs = [ final.nlua final.busted ];
     checkPhase = ''
       runHook preCheck
       export HOME=$(mktemp -d)
-      busted --lua=nlua
+      ${lib.getExe final.busted} --lua=${lib.getExe final.nlua}
       runHook postCheck
     '';
   });
