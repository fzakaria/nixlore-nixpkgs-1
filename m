From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ocamlPackages.mirage-crypto: 1.2.0 -> 2.0.1 Diff: https://github.com/mirage/mirage-crypto/compare/v1.2.0...v2.0.1 Changelog: https://github.com/mirage/mirage-crypto/releases/tag/v2.0.1
Date: Fri, 06 Jun 2025 15:08:18 +0000
Message-ID: <414541.patch.e9978a1d7008@nixpkgs.nixlore.dev>
In-Reply-To: <414541@nixpkgs.nixlore.dev>
References: <414541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414541/commits/e9978a1d7008b08c16f5153ac7806adaccc9637b
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-crypto/default.nix   |  4 +--
 .../ocaml-modules/mirage-crypto/rng-async.nix | 33 -------------------
 .../ocaml-modules/mirage-crypto/rng-eio.nix   | 26 ---------------
 .../ocaml-modules/mirage-crypto/rng-lwt.nix   | 26 ---------------
 .../mirage-crypto/rng-mirage.nix              |  8 ++---
 pkgs/top-level/ocaml-packages.nix             |  6 ----
 6 files changed, 6 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/mirage-crypto/rng-async.nix
 delete mode 100644 pkgs/development/ocaml-modules/mirage-crypto/rng-eio.nix
 delete mode 100644 pkgs/development/ocaml-modules/mirage-crypto/rng-lwt.nix

diff --git a/pkgs/development/ocaml-modules/mirage-crypto/default.nix b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
index 99c71786d448..21932dea220c 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
@@ -14,11 +14,11 @@ buildDunePackage rec {
   minimalOCamlVersion = "4.13";
 
   pname = "mirage-crypto";
-  version = "1.2.0";
+  version = "2.0.1";
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-crypto/releases/download/v${version}/mirage-crypto-${version}.tbz";
-    hash = "sha256-CVQrzZbB02j/m6iFMQX0wXgdjJTCQA3586wGEO4H5n4=";
+    hash = "sha256-VDDOPD5AYn0tZ6jez1ZaH2EtOb2zP5t2fDvbYB/1oZY=";
   };
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng-async.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng-async.nix
deleted file mode 100644
index b5d5acc232ac..000000000000
--- a/pkgs/development/ocaml-modules/mirage-crypto/rng-async.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildDunePackage,
-  mirage-crypto,
-  mirage-crypto-rng,
-  dune-configurator,
-  async,
-  logs,
-  ohex,
-}:
-
-buildDunePackage {
-  pname = "mirage-crypto-rng-async";
-
-  inherit (mirage-crypto) version src;
-
-  buildInputs = [
-    dune-configurator
-  ];
-
-  propagatedBuildInputs = [
-    async
-    logs
-    mirage-crypto
-    mirage-crypto-rng
-  ];
-
-  doCheck = true;
-  checkInputs = [ ohex ];
-
-  meta = mirage-crypto.meta // {
-    description = "Feed the entropy source in an Async-friendly way";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng-eio.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng-eio.nix
deleted file mode 100644
index c36dd79745ce..000000000000
--- a/pkgs/development/ocaml-modules/mirage-crypto/rng-eio.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  buildDunePackage,
-  mirage-crypto-rng,
-  eio,
-  eio_main,
-  ohex,
-}:
-
-buildDunePackage {
-  pname = "mirage-crypto-rng-eio";
-
-  inherit (mirage-crypto-rng) version src;
-
-  doCheck = true;
-  checkInputs = [
-    eio_main
-    ohex
-  ];
-
-  propagatedBuildInputs = [
-    mirage-crypto-rng
-    eio
-  ];
-
-  meta = mirage-crypto-rng.meta;
-}
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng-lwt.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng-lwt.nix
deleted file mode 100644
index d36595708a9d..000000000000
--- a/pkgs/development/ocaml-modules/mirage-crypto/rng-lwt.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  buildDunePackage,
-  mirage-crypto-rng,
-  duration,
-  logs,
-  mtime,
-  lwt,
-}:
-
-buildDunePackage {
-  pname = "mirage-crypto-rng-lwt";
-
-  inherit (mirage-crypto-rng) version src;
-
-  doCheck = true;
-
-  propagatedBuildInputs = [
-    mirage-crypto-rng
-    duration
-    logs
-    mtime
-    lwt
-  ];
-
-  meta = mirage-crypto-rng.meta;
-}
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng-mirage.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng-mirage.nix
index 8265808c5732..b974a6adc0f7 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/rng-mirage.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/rng-mirage.nix
@@ -3,8 +3,8 @@
   mirage-crypto-rng,
   duration,
   mirage-runtime,
-  mirage-time,
-  mirage-clock,
+  mirage-mtime,
+  mirage-sleep,
   mirage-unix,
   mirage-time-unix,
   mirage-clock-unix,
@@ -30,8 +30,8 @@ buildDunePackage {
     duration
     mirage-crypto-rng
     mirage-runtime
-    mirage-time
-    mirage-clock
+    mirage-mtime
+    mirage-sleep
     logs
     lwt
   ];
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 215827d0b2c4..83707c4f1ebd 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1284,12 +1284,6 @@ let
 
         mirage-crypto-rng = callPackage ../development/ocaml-modules/mirage-crypto/rng.nix { };
 
-        mirage-crypto-rng-async = callPackage ../development/ocaml-modules/mirage-crypto/rng-async.nix { };
-
-        mirage-crypto-rng-eio = callPackage ../development/ocaml-modules/mirage-crypto/rng-eio.nix { };
-
-        mirage-crypto-rng-lwt = callPackage ../development/ocaml-modules/mirage-crypto/rng-lwt.nix { };
-
         mirage-crypto-rng-mirage =
           callPackage ../development/ocaml-modules/mirage-crypto/rng-mirage.nix
             { };
