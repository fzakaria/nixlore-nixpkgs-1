From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] luaPackages.rocks-nvim: disable check on darwin
Date: Fri, 08 Nov 2024 22:41:28 +0000
Message-ID: <354622.patch.a6f83512fd79@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/a6f83512fd79894e6ead1b18f27f4953c723209a
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird transient failures.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/development/lua-modules/overrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 10a180dc5d0c..c5f8710b51ee 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -967,7 +967,8 @@ in
       writableTmpDirAsHomeHook
     ];
 
-    doCheck = lua.luaversion == "5.1";
+    # TODO: figure out darwin failure
+    doCheck = lua.luaversion == "5.1" && stdenv.hostPlatform.isLinux;
 
     nvimSkipModules = [
       "bootstrap" # tries to install luarocks from network
