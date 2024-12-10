From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mirage-crypto-rng-eio: init at 1.1.0
Date: Tue, 10 Dec 2024 19:09:00 +0000
Message-ID: <364012.patch.8b4dc86f5abf@nixpkgs.nixlore.dev>
In-Reply-To: <364012@nixpkgs.nixlore.dev>
References: <364012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364012/commits/8b4dc86f5abf60e2769de0692ae5b486c6a800ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f59f2daba3d5b7f4e7dd00132a7e013864975d88)
---
 .../ocaml-modules/mirage-crypto/rng-eio.nix   | 30 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mirage-crypto/rng-eio.nix

diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng-eio.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng-eio.nix
new file mode 100644
index 000000000000..c832c2986519
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-crypto/rng-eio.nix
@@ -0,0 +1,30 @@
+{
+  buildDunePackage,
+  mirage-crypto,
+  mirage-crypto-rng,
+  dune-configurator,
+  eio,
+  eio_main,
+  ohex,
+}:
+
+buildDunePackage rec {
+  pname = "mirage-crypto-rng-eio";
+
+  inherit (mirage-crypto) version src;
+
+  doCheck = true;
+  checkInputs = [
+    eio_main
+    ohex
+  ];
+
+  buildInputs = [ dune-configurator ];
+  propagatedBuildInputs = [
+    mirage-crypto
+    mirage-crypto-rng
+    eio
+  ];
+
+  meta = mirage-crypto-rng.meta;
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 833d9a91ec60..3431c113c2fb 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1155,6 +1155,8 @@ let
 
     mirage-crypto-rng-async = callPackage ../development/ocaml-modules/mirage-crypto/rng-async.nix { };
 
+    mirage-crypto-rng-eio = callPackage ../development/ocaml-modules/mirage-crypto/rng-eio.nix { };
+
     mirage-crypto-rng-lwt = callPackage ../development/ocaml-modules/mirage-crypto/rng-lwt.nix { };
 
     mirage-crypto-rng-mirage = callPackage ../development/ocaml-modules/mirage-crypto/rng-mirage.nix { };
