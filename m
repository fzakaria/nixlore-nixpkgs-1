From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlformat_0_27_0: init
Date: Wed, 04 Dec 2024 10:26:12 +0000
Message-ID: <361723.patch.4602f70f26ee@nixpkgs.nixlore.dev>
In-Reply-To: <361723@nixpkgs.nixlore.dev>
References: <361723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361723/commits/4602f70f26ee2f4e5c01e99e135517cf07a6ca8b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a128993b4373fc2231ebd1190989bc8a42272dc4)
---
 pkgs/development/ocaml-modules/ocamlformat/generic.nix | 3 ++-
 pkgs/top-level/all-packages.nix                        | 2 +-
 pkgs/top-level/ocaml-packages.nix                      | 1 +
 3 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlformat/generic.nix b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
index d9dfd6dc1b1e..6e6f39630239 100644
--- a/pkgs/development/ocaml-modules/ocamlformat/generic.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, version ? "0.26.2", astring, base, camlp-streams, cmdliner_1_0
+{ lib, fetchurl, version ? "0.27.0", astring, base, camlp-streams, cmdliner_1_0
 , cmdliner_1_1, csexp, dune-build-info, either, fix, fpath, menhirLib, menhirSdk
 , ocaml-version, ocp-indent, odoc-parser, result, stdio, uuseg, uutf
 , janeStreet_0_15, ... }:
@@ -26,6 +26,7 @@ rec {
       "0.26.0" = "sha256-AxSUq3cM7xCo9qocvrVmDkbDqmwM1FexEP7IWadeh30=";
       "0.26.1" = "sha256-2gBuQn8VuexhL7gI1EZZm9m3w+4lq+s9VVdHpw10xtc=";
       "0.26.2" = "sha256-Lk9Za/eqNnqET+g7oPawvxSyplF53cCCNj/peT0DdcU=";
+      "0.27.0" = "sha256-3b9ITAdtCPmUAO6Et5DsIx9cj8vV0zJKZADVOI6EbRU=";
     }."${version}";
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af21457cdbfe..d39c0163c3c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6868,7 +6868,7 @@ with pkgs;
 
   inherit (ocamlPackages)
     ocamlformat # latest version
-    ocamlformat_0_26_2;
+    ocamlformat_0_26_2 ocamlformat_0_27_0;
 
   inherit (ocamlPackages) odig;
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 6f244496f514..cb983434a65b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1337,6 +1337,7 @@ let
     ocamlformat_0_26_0 = ocamlformat.override { version = "0.26.0"; };
     ocamlformat_0_26_1 = ocamlformat.override { version = "0.26.1"; };
     ocamlformat_0_26_2 = ocamlformat.override { version = "0.26.2"; };
+    ocamlformat_0_27_0 = ocamlformat.override { version = "0.27.0"; };
 
     ocamlformat = callPackage ../development/ocaml-modules/ocamlformat/ocamlformat.nix {};
 
