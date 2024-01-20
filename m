From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] cc-wrapper: use libcxx instead of gccForLibs where possible
Date: Sat, 20 Jan 2024 04:51:44 +0000
Message-ID: <282221.patch.bc45b42e120f@nixpkgs.nixlore.dev>
In-Reply-To: <282221@nixpkgs.nixlore.dev>
References: <282221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221/commits/bc45b42e120f30214fbfd766a29422bb70d5946f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `useGccForLibs==true` then `libcxx` is equal to `gccForLibs`, so
we can replace `gccForLibs` with `libcxx` inside of any `if
useGccForLibs` block.
---
 pkgs/build-support/cc-wrapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 3476d3b4ebca..dba42f25cbd5 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -445,10 +445,10 @@ stdenv.mkDerivation {
     ##
     + optionalString (useGccForLibs && isClang) ''
 
-      echo "-B${gccForLibs}/lib/gcc/${targetPlatform.config}/${gccForLibs.version}" >> $out/nix-support/cc-cflags
+      echo "-B${libcxx}/lib/gcc/${targetPlatform.config}/${libcxx.version}" >> $out/nix-support/cc-cflags
     ''
     + optionalString useGccForLibs ''
-      echo "-L${gccForLibs}/lib/gcc/${targetPlatform.config}/${gccForLibs.version}" >> $out/nix-support/cc-ldflags
+      echo "-L${libcxx}/lib/gcc/${targetPlatform.config}/${libcxx.version}" >> $out/nix-support/cc-ldflags
       echo "-L${libcxx_solib}/lib" >> $out/nix-support/cc-ldflags
     ''
 
