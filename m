From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luajit: add loongarch64-linux to bad platforms
Date: Mon, 28 Apr 2025 10:52:10 +0000
Message-ID: <402500.patch.43c1552a56b1@nixpkgs.nixlore.dev>
In-Reply-To: <402500@nixpkgs.nixlore.dev>
References: <402500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402500/commits/43c1552a56b1f6f813c78d41b6f077e99b9c7b0b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index a76595c5f148..f7ab39cfbcad 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -155,7 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
       license = licenses.mit;
       platforms = platforms.linux ++ platforms.darwin;
       badPlatforms = [
-        "riscv64-linux"
+        "loongarch64-linux" # See https://github.com/LuaJIT/LuaJIT/issues/1278
         "riscv64-linux" # See https://github.com/LuaJIT/LuaJIT/issues/628
         "powerpc64le-linux" # `#error "No support for PPC64"`
       ];
