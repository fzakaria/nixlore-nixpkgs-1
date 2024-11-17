From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mirage-crypto-rng: disable test due to slow aarch64 counter
Date: Sun, 17 Nov 2024 04:41:10 +0000
Message-ID: <356634.patch.d99d28675785@nixpkgs.nixlore.dev>
In-Reply-To: <356634@nixpkgs.nixlore.dev>
References: <356634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356634/commits/d99d28675785e8140a4bdb68965670035a9e1907
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test and underlying routine expects a different result each time the
clock is sampled, however the clock only increments at 24MHz (1GHz on
M3) causing the test to fail. Convert the test into a warning.

`https://github.com/mirage/mirage-crypto/issues/216`
---
 .../development/ocaml-modules/mirage-crypto/rng.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
index b1c4be4a6234..3a49ef11fd97 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
@@ -1,11 +1,20 @@
-{ buildDunePackage, mirage-crypto, ohex, ounit2, randomconv, dune-configurator
-, digestif, duration, logs }:
+{ lib, stdenv, buildDunePackage, mirage-crypto, ohex, ounit2, randomconv
+, dune-configurator, digestif, duration, logs }:
 
 buildDunePackage rec {
   pname = "mirage-crypto-rng";
 
   inherit (mirage-crypto) version src;
 
+  # https://github.com/mirage/mirage-crypto/issues/216
+  # aarch64 counter may run at 24MHz causing test to fail
+  postPatch = lib.optionalString stdenv.hostPlatform.isAarch64 ''
+    substituteInPlace tests/test_entropy.ml \
+      --replace-fail \
+        'failwith ("same data from timer at "' \
+        'print_endline ("WARNING: same data from timer at "'
+  '';
+
   doCheck = true;
   checkInputs = [ ohex ounit2 randomconv ];
 
