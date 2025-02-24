From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.tls:_1.0.4_=E2=86=92_2.0.0?=
Date: Mon, 24 Feb 2025 06:16:44 +0000
Message-ID: <384688.patch.a23dab1f2c88@nixpkgs.nixlore.dev>
In-Reply-To: <384688@nixpkgs.nixlore.dev>
References: <384688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384688/commits/a23dab1f2c88554c58ab4d90bb32ef0871a3b5a9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tls/async.nix   | 6 +++---
 pkgs/development/ocaml-modules/tls/default.nix | 4 ++--
 pkgs/development/ocaml-modules/tls/eio.nix     | 9 ++++-----
 pkgs/development/ocaml-modules/tls/lwt.nix     | 6 +++---
 pkgs/development/ocaml-modules/tls/mirage.nix  | 4 ++--
 5 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tls/async.nix b/pkgs/development/ocaml-modules/tls/async.nix
index 906ec0b83b14..d70f6b4b6498 100644
--- a/pkgs/development/ocaml-modules/tls/async.nix
+++ b/pkgs/development/ocaml-modules/tls/async.nix
@@ -4,10 +4,10 @@
   async,
   cstruct-async,
   core,
-  mirage-crypto-rng-async,
+  mirage-crypto-rng,
 }:
 
-buildDunePackage rec {
+buildDunePackage {
   pname = "tls-async";
 
   inherit (tls) src version;
@@ -20,7 +20,7 @@ buildDunePackage rec {
     async
     core
     cstruct-async
-    mirage-crypto-rng-async
+    mirage-crypto-rng
     tls
   ];
 
diff --git a/pkgs/development/ocaml-modules/tls/default.nix b/pkgs/development/ocaml-modules/tls/default.nix
index a576d1327925..71905433743c 100644
--- a/pkgs/development/ocaml-modules/tls/default.nix
+++ b/pkgs/development/ocaml-modules/tls/default.nix
@@ -18,11 +18,11 @@
 
 buildDunePackage rec {
   pname = "tls";
-  version = "1.0.4";
+  version = "2.0.0";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-tls/releases/download/v${version}/tls-${version}.tbz";
-    hash = "sha256-yFt8Gh4ipseWEHsnJVld3iYElMDvBrYdn1O+IuHcQug=";
+    hash = "sha256-aEcNa6hIAHWQjAzGn/6Cq7y7g6t/mI0mYzWhnxLCamI=";
   };
 
   minimalOCamlVersion = "4.08";
diff --git a/pkgs/development/ocaml-modules/tls/eio.nix b/pkgs/development/ocaml-modules/tls/eio.nix
index f8381d2f8fa1..ef32131a26b1 100644
--- a/pkgs/development/ocaml-modules/tls/eio.nix
+++ b/pkgs/development/ocaml-modules/tls/eio.nix
@@ -5,20 +5,19 @@
   eio_main,
   logs,
   mdx,
-  mirage-crypto-rng-eio,
+  mirage-crypto-rng,
   ptime,
   tls,
 }:
 
-buildDunePackage rec {
+buildDunePackage {
   pname = "tls-eio";
 
   inherit (tls) src meta version;
 
   minimalOCamlVersion = "5.0";
 
-  # Tests are not compatible with mirage-crypto-rng 1.2.0
-  doCheck = false;
+  doCheck = true;
   nativeCheckInputs = [
     mdx.bin
   ];
@@ -31,7 +30,7 @@ buildDunePackage rec {
   propagatedBuildInputs = [
     ptime
     eio
-    mirage-crypto-rng-eio
+    mirage-crypto-rng
     tls
   ];
 }
diff --git a/pkgs/development/ocaml-modules/tls/lwt.nix b/pkgs/development/ocaml-modules/tls/lwt.nix
index bc201900742d..76bc7973b16b 100644
--- a/pkgs/development/ocaml-modules/tls/lwt.nix
+++ b/pkgs/development/ocaml-modules/tls/lwt.nix
@@ -2,10 +2,10 @@
   buildDunePackage,
   tls,
   lwt,
-  mirage-crypto-rng-lwt,
+  mirage-crypto-rng,
 }:
 
-buildDunePackage rec {
+buildDunePackage {
   pname = "tls-lwt";
 
   inherit (tls) src meta version;
@@ -16,7 +16,7 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [
     lwt
-    mirage-crypto-rng-lwt
+    mirage-crypto-rng
     tls
   ];
 }
diff --git a/pkgs/development/ocaml-modules/tls/mirage.nix b/pkgs/development/ocaml-modules/tls/mirage.nix
index d15ef5ef84f6..053fff613cb0 100644
--- a/pkgs/development/ocaml-modules/tls/mirage.nix
+++ b/pkgs/development/ocaml-modules/tls/mirage.nix
@@ -3,11 +3,11 @@
   tls,
   fmt,
   lwt,
-  mirage-clock,
   mirage-crypto,
   mirage-crypto-pk,
   mirage-flow,
   mirage-kv,
+  mirage-ptime,
   ptime,
 }:
 
@@ -18,11 +18,11 @@ buildDunePackage {
   propagatedBuildInputs = [
     fmt
     lwt
-    mirage-clock
     mirage-crypto
     mirage-crypto-pk
     mirage-flow
     mirage-kv
+    mirage-ptime
     ptime
     tls
   ];
