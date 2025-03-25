From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.gradio: disable broken test on darwin
Date: Tue, 25 Mar 2025 09:34:49 +0000
Message-ID: <393024.patch.05f3ccdf117b@nixpkgs.nixlore.dev>
In-Reply-To: <393024@nixpkgs.nixlore.dev>
References: <393024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393024/commits/05f3ccdf117b71fa4073f805077ee6710581d3a0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gradio/default.nix         | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 0184f539e946..05c02ca38d2e 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -301,16 +301,21 @@ buildPythonPackage rec {
       "test_updates_stored_up_to_capacity"
       "test_varying_output_forms_with_generators"
     ];
-  disabledTestPaths = [
-    # 100% touches network
-    "test/test_networking.py"
-    "client/python/test/test_client.py"
-    # makes pytest freeze 50% of the time
-    "test/test_interfaces.py"
-
-    # Local network tests dependant on port availability (port 7860-7959)
-    "test/test_routes.py"
-  ];
+  disabledTestPaths =
+    [
+      # 100% touches network
+      "test/test_networking.py"
+      "client/python/test/test_client.py"
+      # makes pytest freeze 50% of the time
+      "test/test_interfaces.py"
+
+      # Local network tests dependant on port availability (port 7860-7959)
+      "test/test_routes.py"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+      # No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package
+      "test/test_pipelines.py"
+    ];
   pytestFlagsArray = [
     "-x" # abort on first failure
     "-m 'not flaky'"
