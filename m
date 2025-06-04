From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.biocaml: remove at 0.11.2
Date: Wed, 04 Jun 2025 05:15:58 +0000
Message-ID: <413802.patch.81b84aa71a8c@nixpkgs.nixlore.dev>
In-Reply-To: <413802@nixpkgs.nixlore.dev>
References: <413802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413802/commits/81b84aa71a8c0e57e752b860034b2fe637c8909b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is broken (does not build with GCC 14) and the library does
not appear to be maintained upstream.
---
 .../ocaml-modules/biocaml/default.nix         | 60 -------------------
 pkgs/top-level/ocaml-packages.nix             | 11 +---
 2 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/biocaml/default.nix

diff --git a/pkgs/development/ocaml-modules/biocaml/default.nix b/pkgs/development/ocaml-modules/biocaml/default.nix
deleted file mode 100644
index 0f5cc4f4c942..000000000000
--- a/pkgs/development/ocaml-modules/biocaml/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  buildDunePackage,
-  fetchFromGitHub,
-  fetchpatch,
-  ounit,
-  async,
-  base64,
-  camlzip,
-  cfstream,
-  core,
-  ppx_jane,
-  ppx_sexp_conv,
-  rresult,
-  uri,
-  xmlm,
-}:
-
-buildDunePackage rec {
-  pname = "biocaml";
-  version = "0.11.2";
-
-  minimalOCamlVersion = "4.11";
-  duneVersion = "3";
-
-  src = fetchFromGitHub {
-    owner = "biocaml";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "01yw12yixs45ya1scpb9jy2f7dw1mbj7741xib2xpq3kkc1hc21s";
-  };
-
-  patches = fetchpatch {
-    url = "https://github.com/biocaml/biocaml/commit/3ef74d0eb4bb48d2fb7dd8b66fb3ad8fe0aa4d78.patch";
-    sha256 = "0rcvf8gwq7sz15mghl9ing722rl2zpnqif9dfxrnpdxiv0rl0731";
-  };
-
-  buildInputs = [
-    ppx_jane
-    ppx_sexp_conv
-  ];
-  checkInputs = [ ounit ];
-  propagatedBuildInputs = [
-    async
-    base64
-    camlzip
-    cfstream
-    core
-    rresult
-    uri
-    xmlm
-  ];
-
-  meta = with lib; {
-    description = "Bioinformatics library for Ocaml";
-    homepage = "http://${pname}.org";
-    maintainers = [ maintainers.bcdarwin ];
-    license = licenses.gpl2;
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 215827d0b2c4..3475e5c627e6 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -104,7 +104,7 @@ let
 
         binning = callPackage ../development/ocaml-modules/binning { };
 
-        biocaml = janeStreet_0_15.biocaml;
+        biocaml = throw "biocaml has been removed"; # 2025-06-04
 
         biotk = callPackage ../development/ocaml-modules/biotk { };
 
@@ -973,15 +973,6 @@ let
                   piqi-ocaml = self.piqi-ocaml.override { inherit piqi; };
                 };
 
-              biocaml =
-                let
-                  angstrom = self.angstrom.override { inherit ppx_let; };
-                in
-                callPackage ../development/ocaml-modules/biocaml {
-                  uri = self.uri.override { inherit angstrom; };
-                  cfstream = self.cfstream.override { inherit core_kernel; };
-                };
-
               ppx_bap = callPackage ../development/ocaml-modules/ppx_bap { };
             }
           )).overrideScope
