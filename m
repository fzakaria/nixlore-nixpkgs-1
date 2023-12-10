From: "arne" <noreply@null.arnes.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Fix lua version used in tests
Date: Sun, 10 Dec 2023 13:30:32 +0000
Message-ID: <273342.patch.68dcfd539272@nixpkgs.nixlore.dev>
In-Reply-To: <273342@nixpkgs.nixlore.dev>
References: <273342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273342/commits/68dcfd539272beef2159802936bf711b464e2242
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 2fda54bef530..ab922111084b 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -70,7 +70,7 @@ let
         inherit executable luaversion;
         luaOnBuild = luaOnBuildForHost.override { inherit packageOverrides; self = luaOnBuild; };
 
-        tests = callPackage ./tests { inherit (luaPackages) wrapLua; };
+        tests = callPackage ./tests { lua = self; inherit (luaPackages) wrapLua; };
 
         inherit luaAttr;
   };
