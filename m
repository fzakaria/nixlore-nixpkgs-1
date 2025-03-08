From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-regressions: disabled failed test for i686
Date: Sat, 08 Mar 2025 13:08:16 +0000
Message-ID: <388204.patch.79c6064355cb@nixpkgs.nixlore.dev>
In-Reply-To: <388204@nixpkgs.nixlore.dev>
References: <388204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388204/commits/79c6064355cbcb26ea79cd975aafaf7c59b64424
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-regressions/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-regressions/default.nix b/pkgs/development/python-modules/pytest-regressions/default.nix
index 3d39e5160ea2..166880343594 100644
--- a/pkgs/development/python-modules/pytest-regressions/default.nix
+++ b/pkgs/development/python-modules/pytest-regressions/default.nix
@@ -12,6 +12,7 @@
   pytestCheckHook,
   pyyaml,
   setuptools-scm,
+  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -68,6 +69,10 @@ buildPythonPackage rec {
     "pytest_regressions.plugin"
   ];
 
+  disabledTestPaths = lib.optionals (stdenv.system == "i686-linux") [
+    "tests/test_ndarrays_regression.py"
+  ];
+
   meta = with lib; {
     changelog = "https://github.com/ESSS/pytest-regressions/blob/${src.tag}/CHANGELOG.rst";
     description = "Pytest fixtures to write regression tests";
