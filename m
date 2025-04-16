From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv-bootstrap-tools: don't copy obsolete libutil from glibc
Date: Wed, 16 Apr 2025 10:56:56 +0000
Message-ID: <399167.patch.32082fde5628@nixpkgs.nixlore.dev>
In-Reply-To: <399167@nixpkgs.nixlore.dev>
References: <399167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399167/commits/32082fde56283b17354e709100e8a39a6f13ab9b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting from glibc 2.34, all functionality previously implemented in
libpthread, libdl, libutil and libanl are now integrated into libc.

https://lists.gnu.org/archive/html/info-gnu/2021-08/msg00001.html

As loongarch64 support was merged into glibc after 2.34, libutil.so is
no longer in there, thus breaking bootstrap.

https://github.com/loongson-community/discussions/issues/29

libdl is not removed because bash still links against it, and libpthread
is not removed because xgcc depends on it to build libatomic.
---
 pkgs/stdenv/linux/stdenv-bootstrap-tools.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix b/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
index 0bc472489c5f..14b8eb9581bd 100644
--- a/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
           cp -d ${libc.out}/lib/libnsl*.so* $out/lib
         ''
         + ''
-          cp -d ${libc.out}/lib/libutil*.so* $out/lib
           cp -d ${libc.out}/lib/libnss*.so* $out/lib
           cp -d ${libc.out}/lib/libresolv*.so* $out/lib
           # Copy all runtime files to enable non-PIE, PIE, static PIE and profile-generated builds
