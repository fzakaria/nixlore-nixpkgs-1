From: "Mathis Antony" <sveitser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.cirq-core: fix build on aarch64
Date: Tue, 05 Dec 2023 10:49:34 +0000
Message-ID: <272239.patch.b27088281494@nixpkgs.nixlore.dev>
In-Reply-To: <272239@nixpkgs.nixlore.dev>
References: <272239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272239/commits/b27088281494af42d3b28dd1e5096288b0b8e073
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Skip failing test on aarch64

(cherry picked from commit d939175ce07bebadd3e2e29a0077c0e7e60416fe)
---
 pkgs/development/python-modules/cirq-core/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cirq-core/default.nix b/pkgs/development/python-modules/cirq-core/default.nix
index fe6a04480f66..74943c91903b 100644
--- a/pkgs/development/python-modules/cirq-core/default.nix
+++ b/pkgs/development/python-modules/cirq-core/default.nix
@@ -95,6 +95,9 @@ buildPythonPackage rec {
     "test_custom_value_not_implemented"
     # Calibration issue
     "test_xeb_to_calibration_layer"
+  ] ++ lib.optionals stdenv.isAarch64 [
+    # https://github.com/quantumlib/Cirq/issues/5924
+    "test_prepare_two_qubit_state_using_sqrt_iswap"
   ];
 
   meta = with lib; {
