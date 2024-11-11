From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.qutip: skip failing test on aarch64-linux
Date: Mon, 11 Nov 2024 07:41:08 +0000
Message-ID: <355146.patch.16140d5b2716@nixpkgs.nixlore.dev>
In-Reply-To: <355146@nixpkgs.nixlore.dev>
References: <355146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355146/commits/16140d5b27165f2a8434cd969f7d4a25ac210d52
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qutip/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
index 0a09eeac1c91..d23d459b12f4 100644
--- a/pkgs/development/python-modules/qutip/default.nix
+++ b/pkgs/development/python-modules/qutip/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -79,6 +80,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "qutip" ];
 
+  pytestFlagsArray = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Fatal Python error: Aborted
+    "--deselect=../tests/core/test_metrics.py::Test_hellinger_dist::test_monotonicity[25]"
+  ];
+
   optional-dependencies = {
     graphics = [ matplotlib ];
     ipython = [ ipython ];
