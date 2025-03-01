From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.nifty8: disable crashing tests on darwin
Date: Sat, 01 Mar 2025 11:08:56 +0000
Message-ID: <386061.patch.d2b3b4975e13@nixpkgs.nixlore.dev>
In-Reply-To: <386061@nixpkgs.nixlore.dev>
References: <386061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386061/commits/d2b3b4975e134ae18fc39639b2d9948ca54d5c3f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nifty8/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
index 2c57393731e4..2ffbde2ed8b2 100644
--- a/pkgs/development/python-modules/nifty8/default.nix
+++ b/pkgs/development/python-modules/nifty8/default.nix
@@ -70,6 +70,19 @@ buildPythonPackage rec {
     openssh
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fatal Python error: Aborted
+    # matplotlib/backend_bases.py", line 2654 in create_with_canvas
+    "test_optimize_kl_domain_expansion"
+    "test_plot_priorsamples"
+  ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fatal Python error: Aborted
+    # matplotlib/backend_bases.py", line 2654 in create_with_canvas
+    "test/test_plot.py"
+  ];
+
   __darwinAllowLocalNetworking = true;
   postCheck =
     lib.optionalString
