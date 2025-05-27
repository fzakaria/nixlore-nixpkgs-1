From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] ocamlPackages.cohttp-async: enable tests, add cohttp_5_3 compatibility
Date: Tue, 27 May 2025 20:10:15 +0000
Message-ID: <411517.patch.c57c4da9a17d@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517/commits/c57c4da9a17d0e1b498df223d329365145999d7f
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/async.nix   | 12 ++++++++----
 pkgs/development/ocaml-modules/cohttp/default.nix |  3 ++-
 pkgs/top-level/ocaml-packages.nix                 |  2 ++
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix
index 9a3b1b0e8923..7d37f69f503d 100644
--- a/pkgs/development/ocaml-modules/cohttp/async.nix
+++ b/pkgs/development/ocaml-modules/cohttp/async.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   buildDunePackage,
   ppx_sexp_conv,
   base,
@@ -18,6 +19,7 @@
   ounit,
   mirage-crypto,
   core,
+  digestif,
 }:
 
 buildDunePackage {
@@ -28,7 +30,7 @@ buildDunePackage {
     src
     ;
 
-  minimalOCamlVersion = "4.14";
+  minimalOCamlVersion = if lib.versionOlder cohttp.version "6.0.0" then "4.14" else "5.1";
 
   buildInputs = [ ppx_sexp_conv ];
 
@@ -49,12 +51,14 @@ buildDunePackage {
     ipaddr
   ];
 
-  # Examples don't compile with core 0.15.  See https://github.com/mirage/ocaml-cohttp/pull/864.
-  doCheck = false;
+  doCheck = true;
   checkInputs = [
     ounit
-    mirage-crypto
     core
+    digestif
+  ]
+  ++ lib.optionals (lib.versionOlder cohttp.version "6.0.0") [
+    mirage-crypto
   ];
 
   meta = cohttp.meta // {
diff --git a/pkgs/development/ocaml-modules/cohttp/default.nix b/pkgs/development/ocaml-modules/cohttp/default.nix
index 6a277a913854..85504e97f58f 100644
--- a/pkgs/development/ocaml-modules/cohttp/default.nix
+++ b/pkgs/development/ocaml-modules/cohttp/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchurl,
   buildDunePackage,
+  ocaml,
   ppx_sexp_conv,
   base64,
   jsonm,
@@ -18,7 +19,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "cohttp";
-  version = "6.2.0";
+  version = if lib.versionAtLeast ocaml.version "4.13" then "6.2.0" else "5.3.1";
 
   minimalOCamlVersion = "4.08";
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8faf3cb3eda6..ea041adb55c1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -261,6 +261,8 @@ let
 
         cohttp-async = callPackage ../development/ocaml-modules/cohttp/async.nix { };
 
+        cohttp-async_5_3 = cohttp-async.override { cohttp = cohttp_5_3; };
+
         cohttp-eio = callPackage ../development/ocaml-modules/cohttp/eio.nix { };
 
         cohttp-lwt = callPackage ../development/ocaml-modules/cohttp/lwt.nix { };
