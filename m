From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] luaformatter: fix x86 darwin
Date: Wed, 02 Oct 2024 04:27:32 +0000
Message-ID: <345839.patch.fa6220fce81a@nixpkgs.nixlore.dev>
In-Reply-To: <345839@nixpkgs.nixlore.dev>
References: <345839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345839/commits/fa6220fce81ab136ce915877aff55fc503ea5edd
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/luaformatter/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/luaformatter/default.nix b/pkgs/development/tools/luaformatter/default.nix
index eb8b5a799ce1..164bfb403c7c 100644
--- a/pkgs/development/tools/luaformatter/default.nix
+++ b/pkgs/development/tools/luaformatter/default.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ antlr4.runtime.cpp yaml-cpp ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString (
+    stdenv.isDarwin && stdenv.isx86_64
+  ) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";
+
   meta = with lib; {
     description = "Code formatter for Lua";
     homepage = "https://github.com/Koihik/LuaFormatter";
