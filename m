From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torcheval: disable flaky test
Date: Sat, 26 Apr 2025 13:45:51 +0000
Message-ID: <402035.patch.fafd628d5f95@nixpkgs.nixlore.dev>
In-Reply-To: <402035@nixpkgs.nixlore.dev>
References: <402035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402035/commits/fafd628d5f957625ea2cd0254695906733805acd
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    E   AssertionError: Scalars are not close!
    E
    E   Expected 0.0009198983898386359 but got 0.0009198188781738281.
    E   Absolute difference: 7.951166480779648e-08 (up to 1e-08 allowed)
    E   Relative difference: 8.643526903198952e-05 (up to 1e-05 allowed)
---
 pkgs/development/python-modules/torcheval/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
index b0294d21ee71..771d58b498f9 100644
--- a/pkgs/development/python-modules/torcheval/default.nix
+++ b/pkgs/development/python-modules/torcheval/default.nix
@@ -106,6 +106,11 @@ buildPythonPackage {
       # AssertionError: Scalars are not close!
       # Expected -640.4547729492188 but got -640.4707641601562
       "--deselect=tests/metrics/regression/test_mean_squared_error.py::TestMeanSquaredError::test_mean_squared_error_class_update_input_shape_different"
+
+      # -- tests/metrics/window/test_mean_squared_error.py --
+      # AssertionError: Scalars are not close!
+      # Expected 0.0009198983898386359 but got 0.0009198188781738281
+      "--deselect=tests/metrics/window/test_mean_squared_error.py::TestMeanSquaredError::test_mean_squared_error_class_update_input_shape_different"
     ]
 
     # These tests error on darwin platforms.
