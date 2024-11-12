From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: fix build for x86_64-darwin on rosetta
Date: Tue, 12 Nov 2024 07:28:18 +0000
Message-ID: <355368.patch.0a7e3b69409f@nixpkgs.nixlore.dev>
In-Reply-To: <355368@nixpkgs.nixlore.dev>
References: <355368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355368/commits/0a7e3b69409fa27338c17adc687c9ad691022322
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circt/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index 6042e95d5c34..d8865be0b754 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -67,12 +67,14 @@ stdenv.mkDerivation rec {
         # Disable some tests on x86_64-darwin
         ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-darwin") [
           # These test seem to pass on hydra (rosetta) but not on x86_64-darwin machines
-          "CIRCT :: Target/ExportSMTLIB/attributes.mlir"
-          "CIRCT :: Target/ExportSMTLIB/basic.mlir"
-          "CIRCT :: circt-bmc/comb-errors.mlir"
-          "CIRCT :: circt-bmc/seq-errors.mlir"
-          # This test was having issues with rosetta
-          "CIRCT :: Dialect/SMT/basic.mlir"
+          "CIRCT :: Target/ExportSMTLIB/.*\.mlir"
+          "CIRCT :: circt-bmc/.*\.mlir"
+          # These tests were having issues on rosetta
+          "CIRCT :: Dialect/.*/Reduction/.*\.mlir"
+          "CIRCT :: Dialect/SMT/.*\.mlir"
+          "CIRCT :: circt-as-dis/.*\.mlir"
+          "CIRCT :: circt-reduce/.*\.mlir"
+          "CIRCT :: circt-test/basic.mlir"
         ];
     in
     if lit-filters != [ ] then lib.strings.concatStringsSep "|" lit-filters else null;
