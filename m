From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] cc-wrapper: eliminate gccForLibs_solib
Date: Sat, 20 Jan 2024 04:51:43 +0000
Message-ID: <282221.patch.e4aa7b830115@nixpkgs.nixlore.dev>
In-Reply-To: <282221@nixpkgs.nixlore.dev>
References: <282221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221/commits/e4aa7b8301152aaa08b2e682f05421781fc15d6d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous commit sets `libcxx` equal to `gccForLibs` whenever
`useGccForLibs` is `true`.  This allows us to eliminate all uses of
`gccForLibs`.
---
 pkgs/build-support/cc-wrapper/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index bd5482b2b7ec..3476d3b4ebca 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -109,8 +109,6 @@ let
     && !(stdenv.targetPlatform.useAndroidPrebuilt or false)
     && !(stdenv.targetPlatform.isiOS or false)
     && gccForLibs != null;
-  gccForLibs_solib = getLib gccForLibs
-    + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
 
   libcxx =
     if libcxx_args != null
@@ -119,7 +117,7 @@ let
     then getLib gccForLibs
     else null;
 
-  # Analogously to cc_solib and gccForLibs_solib
+  # Analogously to cc_solib
   libcxx_solib = "${lib.getLib libcxx_args}/lib";
 
   # The following two functions, `isGccArchSupported` and
@@ -451,7 +449,7 @@ stdenv.mkDerivation {
     ''
     + optionalString useGccForLibs ''
       echo "-L${gccForLibs}/lib/gcc/${targetPlatform.config}/${gccForLibs.version}" >> $out/nix-support/cc-ldflags
-      echo "-L${gccForLibs_solib}/lib" >> $out/nix-support/cc-ldflags
+      echo "-L${libcxx_solib}/lib" >> $out/nix-support/cc-ldflags
     ''
 
     # TODO We would like to connect this to `useGccForLibs`, but we cannot yet
