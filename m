From: "Mathis Antony" <sveitser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use lua.pkgs.isLuaJIT
Date: Sat, 25 May 2024 12:37:07 +0000
Message-ID: <314576.patch.a9bf74b3adbb@nixpkgs.nixlore.dev>
In-Reply-To: <314576@nixpkgs.nixlore.dev>
References: <314576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314576/commits/a9bf74b3adbb3833987c4f8cba18d54159124095
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 0bbceee78a42..3291cc97cf5d 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -735,7 +735,7 @@ in
     };
 
     NIX_LDFLAGS = lib.optionalString stdenv.isDarwin
-      (if lib.hasPrefix "luajit" lua.name then "-lluajit-${lua.luaversion}" else "-llua");
+      (if lua.pkgs.isLuaJIT then "-lluajit-${lua.luaversion}" else "-llua");
 
     nativeBuildInputs = oa.nativeBuildInputs ++ [
       cargo
