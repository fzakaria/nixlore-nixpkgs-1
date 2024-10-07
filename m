From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libredirect: fix install name on aarch64-darwin
Date: Mon, 07 Oct 2024 04:17:48 +0000
Message-ID: <347012.patch.4ebdf0442f00@nixpkgs.nixlore.dev>
In-Reply-To: <347012@nixpkgs.nixlore.dev>
References: <347012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347012/commits/4ebdf0442f00a12b12f989fe86ef25b02c4ae1a3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install name should be the full path. This matches x86_64-darwin.
---
 pkgs/build-support/libredirect/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
index 1b8ebcaeacdd..0fe1e04d6aea 100644
--- a/pkgs/build-support/libredirect/default.nix
+++ b/pkgs/build-support/libredirect/default.nix
@@ -45,6 +45,7 @@ else stdenv.mkDerivation rec {
       -isystem ${llvmPackages.libclang.lib}/lib/clang/*/include \
       -L${llvmPackages.clang.libc}/lib \
       -Wl,-install_name,$libName \
+      -Wl,-install_name,$out/lib/$libName \
       -Wall -std=c99 -O3 -fPIC libredirect.c \
       -shared -o "$libName"
     '' else if stdenv.hostPlatform.isDarwin then ''
