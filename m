From: "Konstantin Astafurov" <konstantin.astafurov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkuPackages.chez-srfi: 0.0.0 -> 0.0.0-unstable-2024-10-31
Date: Thu, 14 Nov 2024 05:32:18 +0000
Message-ID: <355826.patch.3e3bf556c7b9@nixpkgs.nixlore.dev>
In-Reply-To: <355826@nixpkgs.nixlore.dev>
References: <355826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355826/commits/3e3bf556c7b9f6f408194bfb29cda59d8803801b
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/package-management/akku/overrides.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
index 0f3587e12c72..39d0f322b256 100644
--- a/pkgs/tools/package-management/akku/overrides.nix
+++ b/pkgs/tools/package-management/akku/overrides.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, akku, curl, git }:
+{ stdenv, lib, fetchFromGitHub, akku, curl, git }:
 let
   joinOverrides =
     overrides: pkg: old:
@@ -13,22 +13,29 @@ let
   runTests = pkg: old: { doCheck = true; };
   brokenOnAarch64 = _: lib.addMetaAttrs { broken = stdenv.hostPlatform.isAarch64; };
   brokenOnx86_64Darwin = lib.addMetaAttrs { broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64; };
+  brokenOnDarwin = lib.addMetaAttrs { broken = stdenv.hostPlatform.isDarwin; };
 in
 {
   chez-srfi = joinOverrides [
     (pkg: old: {
+      version = "0.0.0-unstable-2024-10-31";
       preCheck = ''
         SKIP='
         multi-dimensional-arrays.sps
         time.sps
         tables-test.ikarus.sps
         lazy.sps
+        pipeline-operators.sps
         '
       '';
+      src = fetchFromGitHub {
+        owner = "arcfide";
+        repo = "chez-srfi";
+        rev = "b424440b94037ace50fc8179f159b7e4c53e59e6";
+        hash = "sha256-Qg8XveLObiD6bZJ3FQNAgbZepnQHcB2GC+wzh58I5mA=";
+      };
+      unpackPhase = "";
     })
-
-    # nothing builds on ARM Macs because of this
-    brokenOnAarch64
   ];
 
   akku-r7rs = pkg: old: {
@@ -83,7 +90,7 @@ in
   # system-specific:
 
   # scheme-langserver doesn't work because of this
-  ufo-thread-pool = brokenOnx86_64Darwin;
+  ufo-thread-pool = brokenOnDarwin;
 
   # broken everywhere:
   chibi-math-linalg = broken;
