From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libredirect: update for new Darwin SDK on aarch64-darwin
Date: Mon, 07 Oct 2024 04:17:49 +0000
Message-ID: <347012.patch.9167e4fbcdde@nixpkgs.nixlore.dev>
In-Reply-To: <347012@nixpkgs.nixlore.dev>
References: <347012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347012/commits/9167e4fbcddedf5738a5441ed7bbd310f01cdbe1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The location of `libSystem.tbd` depends on the SDK, making it
effectively dynamic. It must be located relative to the `SDKROOT`
instead of to `clang.libc`.
---
 pkgs/build-support/libredirect/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
index 0fe1e04d6aea..c30f4c90e2e6 100644
--- a/pkgs/build-support/libredirect/default.nix
+++ b/pkgs/build-support/libredirect/default.nix
@@ -41,10 +41,9 @@ else stdenv.mkDerivation rec {
     # like arm64(e).
     PATH=${bintools-unwrapped}/bin:${llvmPackages.clang-unwrapped}/bin:$PATH \
       clang -arch x86_64 -arch arm64 -arch arm64e \
-      -isystem ${llvmPackages.clang.libc}/include \
+      -isystem "$SDKROOT/usr/include" \
       -isystem ${llvmPackages.libclang.lib}/lib/clang/*/include \
-      -L${llvmPackages.clang.libc}/lib \
-      -Wl,-install_name,$libName \
+      "-L$SDKROOT/usr/lib" \
       -Wl,-install_name,$out/lib/$libName \
       -Wall -std=c99 -O3 -fPIC libredirect.c \
       -shared -o "$libName"
