From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.linol:_0.5_=E2=86=92_0.6?=
Date: Wed, 31 Jul 2024 17:13:48 +0000
Message-ID: <331337.patch.467d6e004342@nixpkgs.nixlore.dev>
In-Reply-To: <331337@nixpkgs.nixlore.dev>
References: <331337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331337/commits/467d6e00434238ca23123e791ec477f569c1ec1c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use upstream release artifact rather that a source-code snapshot,
as per upstream suggestion.
---
 pkgs/development/compilers/ligo/default.nix     |  2 ++
 .../ligo/make-compatible-with-linol-0_6.patch   | 13 +++++++++++++
 .../development/ocaml-modules/linol/default.nix | 17 +++++------------
 3 files changed, 20 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/compilers/ligo/make-compatible-with-linol-0_6.patch

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index eb3fe8004aa6..74819dd9446f 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -24,6 +24,8 @@ ocamlPackages.buildDunePackage rec {
     fetchSubmodules = true;
   };
 
+  patches = [ ./make-compatible-with-linol-0_6.patch ];
+
   # The build picks this up for ligo --version
   LIGO_VERSION = version;
 
diff --git a/pkgs/development/compilers/ligo/make-compatible-with-linol-0_6.patch b/pkgs/development/compilers/ligo/make-compatible-with-linol-0_6.patch
new file mode 100644
index 000000000000..659ca3faaf73
--- /dev/null
+++ b/pkgs/development/compilers/ligo/make-compatible-with-linol-0_6.patch
@@ -0,0 +1,13 @@
+diff --git a/src/bin/cli.ml b/src/bin/cli.ml
+index 36ee98cbec..960bfc85a0 100644
+--- a/src/bin/cli.ml
++++ b/src/bin/cli.ml
+@@ -3537,7 +3537,7 @@ module Lsp_server = struct
+           ~session_id
+           ~skip_analytics
+       in
+-      let server = Linol_lwt.Jsonrpc2.create_stdio (s :> Linol_lwt.Jsonrpc2.server) in
++      let server = Linol_lwt.Jsonrpc2.create_stdio ~env:() (s :> Linol_lwt.Jsonrpc2.server) in
+       let shutdown () = Poly.(s#get_status = `ReceivedExit) in
+       let task = Linol_lwt.Jsonrpc2.run ~shutdown server in
+       let analytics_job =
diff --git a/pkgs/development/ocaml-modules/linol/default.nix b/pkgs/development/ocaml-modules/linol/default.nix
index 28f2bc105d15..dc7ee4835801 100644
--- a/pkgs/development/ocaml-modules/linol/default.nix
+++ b/pkgs/development/ocaml-modules/linol/default.nix
@@ -1,22 +1,15 @@
-{ lib, fetchFromGitHub, fetchpatch, buildDunePackage, yojson, logs, lsp, ppx_yojson_conv_lib, trace }:
+{ lib, fetchurl, buildDunePackage, yojson, logs, lsp, ppx_yojson_conv_lib, trace }:
 
 buildDunePackage
 rec {
   pname = "linol";
-  version = "0.5";
+  version = "0.6";
 
   minimalOCamlVersion = "4.14";
 
-  src = fetchFromGitHub {
-    owner = "c-cube";
-    repo = "linol";
-    rev = "v${version}";
-    hash = "sha256-ULPOB/hb+2VXDB/eK66WDDh/wj0bOwUt0tZsiIXqndo=";
-  };
-
-  patches = fetchpatch {
-    url = "https://github.com/c-cube/linol/commit/d8ebcf9a60f1e7251d14cdcd0b2ebd5b7f8eec6d.patch";
-    hash = "sha256-JHR0P0X3ep5HvDWW43dMb452/WsFKS4e+5Qhk4MzaxQ=";
+  src = fetchurl {
+    url = "https://github.com/c-cube/linol/releases/download/v${version}/linol-${version}.tbz";
+    hash = "sha256-MwEisPJdzZN1VRnssotvExNMYOQdffS+Y2B8ZSUDVfo=";
   };
 
   propagatedBuildInputs = [ yojson logs lsp ppx_yojson_conv_lib trace ];
