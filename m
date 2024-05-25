From: "Mathis Antony" <sveitser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use lua.pkgs.isLuaJIT
Date: Sat, 25 May 2024 14:23:03 +0000
Message-ID: <314611.patch.199c077a49f9@nixpkgs.nixlore.dev>
In-Reply-To: <314611@nixpkgs.nixlore.dev>
References: <314611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314611/commits/199c077a49f9062678d07a409629e0b89916dbd8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a9bf74b3adbb3833987c4f8cba18d54159124095)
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
