From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.floorp: fix the eval
Date: Wed, 12 Mar 2025 22:04:50 +0000
Message-ID: <389369.patch.b7f9b39fac02@nixpkgs.nixlore.dev>
In-Reply-To: <389369@nixpkgs.nixlore.dev>
References: <389369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389369/commits/b7f9b39fac020c12d8acc4bd0e5411ab704157b3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change test eval fails as:

    $ nix build --no-link -f. nixosTests.floorp
    error:
       … while evaluating a branch condition
         at nixos/tests/all-tests.nix:21:5:
           20|   discoverTests = val:
           21|     if isAttrs val
             |     ^
           22|     then

       … while calling the 'isAttrs' builtin
         at nixos/tests/all-tests.nix:21:8:
           20|   discoverTests = val:
           21|     if isAttrs val
             |        ^
           22|     then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called without required argument 'lib'
       at nixos/tests/firefox.nix:1:1:
            1| {
             | ^
            2|   lib,
---
 nixos/tests/firefox.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 53dac8c3b794..34835cf0e2c7 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   pkgs,
   firefoxPackage,
   ...
@@ -39,7 +38,7 @@
 
   testScript =
     let
-      exe = lib.getExe firefoxPackage;
+      exe = pkgs.lib.getExe firefoxPackage;
     in
     ''
       from contextlib import contextmanager
