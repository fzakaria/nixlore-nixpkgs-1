From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorscan: fix building with clang on linux
Date: Thu, 28 Nov 2024 14:23:28 +0000
Message-ID: <359857.patch.6d8d1e3cec1c@nixpkgs.nixlore.dev>
In-Reply-To: <359857@nixpkgs.nixlore.dev>
References: <359857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359857/commits/6d8d1e3cec1c1453b9a4802240649fcabc761b15
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The llvm-nm does not accept shortened values in the format option.

error: : --format value should be one of: bsd, posix, sysv, darwin, just-symbols
---
 pkgs/by-name/ve/vectorscan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vectorscan/package.nix b/pkgs/by-name/ve/vectorscan/package.nix
index 206fb21b02eb..400a56b3da39 100644
--- a/pkgs/by-name/ve/vectorscan/package.nix
+++ b/pkgs/by-name/ve/vectorscan/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
       --replace-fail "libdir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@" "libdir=@CMAKE_INSTALL_LIBDIR@" \
       --replace-fail "includedir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@" "includedir=@CMAKE_INSTALL_INCLUDEDIR@"
     substituteInPlace cmake/build_wrapper.sh \
-      --replace-fail 'nm' '${stdenv.cc.targetPrefix}nm' \
+      --replace-fail 'nm -f p ' '${stdenv.cc.targetPrefix}nm --format=posix ' \
       --replace-fail 'objcopy' '${stdenv.cc.targetPrefix}objcopy'
   '';
 
