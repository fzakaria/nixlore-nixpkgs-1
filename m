From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlformat_0_19_0 - 0_22_4: Require ocamlPackages_4_14
Date: Sat, 22 Jun 2024 20:12:12 +0000
Message-ID: <321827.patch.6eaa340cabd2@nixpkgs.nixlore.dev>
In-Reply-To: <321827@nixpkgs.nixlore.dev>
References: <321827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321827/commits/6eaa340cabd2d0322df8879f56a5d1550f6c8239
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCamlformat versions below 0.23.0 do not build with the default
'ocamlPackages'.

This can be tested like this:

    set -e
    nix-build . -A ocamlformat_0_25_1
    nix-build . -A ocamlformat_0_24_1
    nix-build . -A ocamlformat_0_23_0
    nix-build . -A ocamlformat_0_22_4
    nix-build . -A ocamlformat_0_21_0
    nix-build . -A ocamlformat_0_20_1
    nix-build . -A ocamlformat_0_20_0
    nix-build . -A ocamlformat_0_19_0
---
 pkgs/top-level/all-packages.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f52160e15aea..182a4d6539c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16401,11 +16401,14 @@ with pkgs;
 
   ocaml-crunch = ocamlPackages.crunch.bin;
 
+  inherit (ocaml-ng.ocamlPackages_4_14)
+    ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0
+    ocamlformat_0_22_4;
+
   inherit (ocamlPackages)
     ocamlformat # latest version
-    ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0
-    ocamlformat_0_22_4 ocamlformat_0_23_0 ocamlformat_0_24_1 ocamlformat_0_25_1
-    ocamlformat_0_26_0 ocamlformat_0_26_1 ocamlformat_0_26_2;
+    ocamlformat_0_23_0 ocamlformat_0_24_1 ocamlformat_0_25_1 ocamlformat_0_26_0
+    ocamlformat_0_26_1 ocamlformat_0_26_2;
 
   inherit (ocamlPackages) odig;
 
