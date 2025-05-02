From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.transitions: disable broken test on darwin
Date: Fri, 02 May 2025 04:13:24 +0000
Message-ID: <403532.patch.e6225c04a97b@nixpkgs.nixlore.dev>
In-Reply-To: <403532@nixpkgs.nixlore.dev>
References: <403532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403532/commits/e6225c04a97bd88356e38e2c85aa994fa0db6cb5
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/transitions/default.nix        | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/transitions/default.nix b/pkgs/development/python-modules/transitions/default.nix
index 545e5667da8c..a7b5535c9dcc 100644
--- a/pkgs/development/python-modules/transitions/default.nix
+++ b/pkgs/development/python-modules/transitions/default.nix
@@ -42,6 +42,11 @@ buildPythonPackage rec {
     export HOME=$TMPDIR
   '';
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # sleep is not accurate on Darwin
+    "tests/test_async.py"
+  ];
+
   disabledTests =
     [
       "test_diagram"
@@ -50,6 +55,16 @@ buildPythonPackage rec {
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Upstream issue https://github.com/pygraphviz/pygraphviz/issues/441
       "test_binary_stream"
+
+      # sleep is not accurate on Darwin
+      "test_timeout"
+      "test_timeout_callbacks"
+      "test_timeout_transitioning"
+      "test_thread_access"
+      "test_parallel_access"
+      "test_parallel_deep"
+      "test_conditional_access"
+      "test_pickle"
     ];
 
   pythonImportsCheck = [ "transitions" ];
