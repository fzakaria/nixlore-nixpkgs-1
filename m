From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] luaPackages.lze: refactor checkPhase
Date: Sun, 17 Nov 2024 15:27:18 +0000
Message-ID: <356736.patch.0c276c98c848@nixpkgs.nixlore.dev>
In-Reply-To: <356736@nixpkgs.nixlore.dev>
References: <356736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356736/commits/0c276c98c84814e469cbe988d2297bd13f264f93
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move checkInputs into custom checkPhase so they propogate to vim plugin.
---
 pkgs/development/lua-modules/overrides.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index eca0275925dd..9c753d6ff37d 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -544,11 +544,10 @@ in
 
   lze  = prev.lze.overrideAttrs(oa: {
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
