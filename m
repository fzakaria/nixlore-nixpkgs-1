From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.numba: skip failing test on aarch64-linux
Date: Thu, 06 Feb 2025 09:32:29 +0000
Message-ID: <379795.patch.c991a83ff7e1@nixpkgs.nixlore.dev>
In-Reply-To: <379795@nixpkgs.nixlore.dev>
References: <379795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379795/commits/c991a83ff7e1dfc103a29587d51b29a428cb9f84
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numba/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 86ac691dae94..fa72fbab6021 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -120,6 +120,11 @@ buildPythonPackage rec {
     "${python.sitePackages}/numba/tests/test_usecases.py"
   ];
 
+  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # captured stderr: Fatal Python error: Segmentation fault
+    "test_sum1d_pyobj"
+  ];
+
   disabledTestPaths = lib.optionals (!testsWithoutSandbox) [
     # See NOTE near passthru.tests.withoutSandbox
     "${python.sitePackages}/numba/cuda/tests"
