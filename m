From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.benchmark: modernized derivation - Added longDescription and changelog - Added minimalOCamlVersion
Date: Sat, 07 Jun 2025 07:10:49 +0000
Message-ID: <414669.patch.3125f89d99b1@nixpkgs.nixlore.dev>
In-Reply-To: <414669@nixpkgs.nixlore.dev>
References: <414669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414669/commits/3125f89d99b1e8492f4235fcf1269dc83b8fca66
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/benchmark/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/ocaml-modules/benchmark/default.nix b/pkgs/development/ocaml-modules/benchmark/default.nix
index dad8643722f3..01dac2e3ec26 100644
--- a/pkgs/development/ocaml-modules/benchmark/default.nix
+++ b/pkgs/development/ocaml-modules/benchmark/default.nix
@@ -8,6 +8,8 @@ buildDunePackage rec {
   pname = "benchmark";
   version = "1.7";
 
+  minimalOCamlVersion = "4.03";
+
   src = fetchurl {
     url = "https://github.com/Chris00/ocaml-benchmark/releases/download/v${version}/benchmark-${version}.tbz";
     hash = "sha256-Aij7vJzamNWQfjLeGgENlIp6Il8+Wc9hsahr4eDGs68=";
@@ -16,6 +18,12 @@ buildDunePackage rec {
   meta = {
     homepage = "https://github.com/Chris00/ocaml-benchmark";
     description = "Benchmark running times of code";
+    longDescription = ''
+      This module provides a set of tools to measure the running times of
+      your functions and to easily compare the results.  A statistical test
+      is used to determine whether the results truly differ.
+    '';
+    changelog = "https://raw.githubusercontent.com/Chris00/ocaml-benchmark/refs/tags/v${version}/CHANGES.md";
     license = lib.licenses.lgpl3;
   };
 }
