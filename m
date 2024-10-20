From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python312Packages.holoview: enable tests
Date: Sun, 20 Oct 2024 21:11:11 +0000
Message-ID: <350096.patch.45d55e1d2086@nixpkgs.nixlore.dev>
In-Reply-To: <350096@nixpkgs.nixlore.dev>
References: <350096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350096/commits/45d55e1d2086536191acb4c7005b1011b7f948fd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/holoviews/default.nix      | 25 +++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
index 51f7dbeedabd..5f1963bcdc38 100644
--- a/pkgs/development/python-modules/holoviews/default.nix
+++ b/pkgs/development/python-modules/holoviews/default.nix
@@ -15,6 +15,11 @@
   panel,
   param,
   pyviz-comms,
+
+  # tests
+  pytestCheckHook,
+  pytest-cov,
+  flaky,
 }:
 
 buildPythonPackage rec {
@@ -43,8 +48,24 @@ buildPythonPackage rec {
     pyviz-comms
   ];
 
-  # tests not fully included with pypi release
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov
+    flaky
+  ];
+
+  disabledTests = [
+    # All the below fail due to some change in flaky API
+    "test_periodic_param_fn_non_blocking"
+    "test_callback_cleanup"
+    "test_poly_edit_callback"
+    "test_launch_server_with_complex_plot"
+    "test_launch_server_with_stream"
+    "test_launch_simple_server"
+    "test_server_dynamicmap_with_dims"
+    "test_server_dynamicmap_with_stream"
+    "test_server_dynamicmap_with_stream_dims"
+  ];
 
   pythonImportsCheck = [ "holoviews" ];
 
