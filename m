From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ndindex: fix Hypothesis test timeouts
Date: Sun, 02 Feb 2025 11:29:38 +0000
Message-ID: <378789.patch.95a92d59ddb9@nixpkgs.nixlore.dev>
In-Reply-To: <378789@nixpkgs.nixlore.dev>
References: <378789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378789/commits/95a92d59ddb99dc714d0f8a51f8d45a298ebc01c
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ndindex/default.nix        | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ndindex/default.nix b/pkgs/development/python-modules/ndindex/default.nix
index ad222111112d..2c8fec5e26d3 100644
--- a/pkgs/development/python-modules/ndindex/default.nix
+++ b/pkgs/development/python-modules/ndindex/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  python,
 
   # build-system
   cython,
@@ -36,15 +37,28 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pytest.ini \
-      --replace "--flakes" ""
+      --replace-fail "--flakes" ""
   '';
 
   optional-dependencies.arrays = [ numpy ];
 
   pythonImportsCheck = [ "ndindex" ];
 
+  # fix Hypothesis timeouts
   preCheck = ''
     cd $out
+
+    echo > ${python.sitePackages}/ndindex/tests/conftest.py <<EOF
+
+    import hypothesis
+
+    hypothesis.settings.register_profile(
+      "ci",
+      deadline=None,
+      print_blob=True,
+      derandomize=True,
+    )
+    EOF
   '';
 
   nativeCheckInputs = [
@@ -54,8 +68,13 @@ buildPythonPackage rec {
     sympy
   ] ++ optional-dependencies.arrays;
 
+  pytestFlagsArray = [
+    "--hypothesis-profile"
+    "ci"
+  ];
+
   meta = with lib; {
-    description = "";
+    description = "Python library for manipulating indices of ndarrays";
     homepage = "https://github.com/Quansight-Labs/ndindex";
     changelog = "https://github.com/Quansight-Labs/ndindex/releases/tag/${version}";
     license = licenses.mit;
