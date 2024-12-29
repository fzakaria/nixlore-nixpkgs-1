From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc_unpacker: fix build
Date: Sun, 29 Dec 2024 06:24:14 +0000
Message-ID: <369012.patch.33a28d82f0f1@nixpkgs.nixlore.dev>
In-Reply-To: <369012@nixpkgs.nixlore.dev>
References: <369012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369012/commits/33a28d82f0f17344b1816f8036a290b81d668263
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc_unpacker/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ar/arc_unpacker/package.nix b/pkgs/by-name/ar/arc_unpacker/package.nix
index a4ccc53567dc..e11506a976c6 100644
--- a/pkgs/by-name/ar/arc_unpacker/package.nix
+++ b/pkgs/by-name/ar/arc_unpacker/package.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation {
   postPatch = ''
     cp ${catch2}/include/catch2/catch.hpp tests/test_support/catch.h
     sed '1i#include <limits>' -i src/dec/eagls/pak_archive_decoder.cc # gcc12
+    sed '1i#include <vector>' -i src/flow/cli_facade.h # gcc14
   '';
 
   nativeBuildInputs = [
