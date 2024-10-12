From: =?utf-8?q?Joel_H=C3=B6ner?= <athre0z@zyantific.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zydis: propagate zycore dependency
Date: Sat, 12 Oct 2024 14:25:28 +0000
Message-ID: <348099.patch.666ed31e6411@nixpkgs.nixlore.dev>
In-Reply-To: <348099@nixpkgs.nixlore.dev>
References: <348099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348099/commits/666ed31e64111c86957c5392a48fd04ad71c4582
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes issues with using CMake `find_package` to link Zydis, which
in turn attempts to `find_package` Zycore.
---
 pkgs/by-name/zy/zydis/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zy/zydis/package.nix b/pkgs/by-name/zy/zydis/package.nix
index 610989ce9f2e..94acc6dbb4a1 100644
--- a/pkgs/by-name/zy/zydis/package.nix
+++ b/pkgs/by-name/zy/zydis/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ zycore ];
+  propagatedBuildInputs = [ zycore ];
   cmakeFlags = [
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
