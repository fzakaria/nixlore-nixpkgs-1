From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redict.tests: fix the eval
Date: Sat, 18 Jan 2025 22:54:49 +0000
Message-ID: <374899.patch.fdf0d3c72ead@nixpkgs.nixlore.dev>
In-Reply-To: <374899@nixpkgs.nixlore.dev>
References: <374899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374899/commits/fdf0d3c72eadcfefc3cf92e5ca2f54e1fda32c06
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the test fails to eval as it does not exits:

    $ nix build --no-link -f. redict.tests.redict
    error: attribute 'redict' missing
           at pkgs/by-name/re/redict/package.nix:83:27:
               82|
               83|   passthru.tests.redict = nixosTests.redict;
                 |                           ^
               84|
           Did you mean redis?
---
 pkgs/by-name/re/redict/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/re/redict/package.nix b/pkgs/by-name/re/redict/package.nix
index 5cc3d0f42615..cbda55fa8b01 100644
--- a/pkgs/by-name/re/redict/package.nix
+++ b/pkgs/by-name/re/redict/package.nix
@@ -6,7 +6,6 @@
   lua,
   jemalloc,
   pkg-config,
-  nixosTests,
   tcl,
   which,
   ps,
@@ -104,8 +103,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
-  passthru.tests.redict = nixosTests.redict;
-
   meta = {
     homepage = "https://redict.io";
     description = "Distributed key/value store";
