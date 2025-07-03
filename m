From: =?utf-8?q?Radim_Kr=C4=8Dm=C3=A1=C5=99?= <radim@krcmar.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc15: fix cross compiler builds
Date: Thu, 03 Jul 2025 10:42:46 +0000
Message-ID: <422046.patch.79303c7532e8@nixpkgs.nixlore.dev>
In-Reply-To: <422046@nixpkgs.nixlore.dev>
References: <422046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422046/commits/79303c7532e84307c59e1fef2c89e844b2b0a580
X-GitHub-Login: radimkrcmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building cross compilers fails because libstdc++-target.patch does not
apply:

  > Running phase: patchPhase
  > applying patch /nix/store/m65mm399kh8q6h8k836hln3h0y8k7lw7-libstdc++-target.patch
  > patching file Makefile.in
  > Hunk #1 succeeded at 303 (offset 37 lines).
  > Hunk #2 FAILED at 292.
  > 1 out of 2 hunks FAILED -- saving rejects to file Makefile.in.rej

As I understand the patch, it was supposed to fix GCC cross compiler for
mingw32.  I built mingw32/mingwW64/aarch64-multiplatform/riscv64 cross
compilers on x86_64-linux without applying the patch, and it does not
seem necessary anymore.  It's possible we didn't need this patch for
quite a while, but I haven't tested that.

Do not apply libstdc++-target.patch starting with gcc15.

Signed-off-by: Radim Krčmář <radim@krcmar.dev>
---
 pkgs/development/compilers/gcc/patches/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 9a55332ade9b..f4f06bb4e23e 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -71,7 +71,7 @@ in
   hash = "sha256-bnHKJP5jR8rNJjRTi58/N/qZ5fPkuFBk7WblJWQpKOs=";
 })
 # Pass the path to a C++ compiler directly in the Makefile.in
-++ optional (!lib.systems.equals targetPlatform hostPlatform) ./libstdc++-target.patch
+++ optional (!lib.systems.equals targetPlatform hostPlatform && !atLeast15) ./libstdc++-target.patch
 ++ optionals (noSysDirs) (
   [
     # Do not try looking for binaries and libraries in /lib and /usr/lib
