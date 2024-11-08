From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.whispers: add missing deps, unbreak
Date: Fri, 08 Nov 2024 14:27:52 +0000
Message-ID: <354501.patch.acb3dd99091c@nixpkgs.nixlore.dev>
In-Reply-To: <354501@nixpkgs.nixlore.dev>
References: <354501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354501/commits/acb3dd99091c2dadcf8b8447faff09834f38b206
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/whispers/default.nix       | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/development/python-modules/whispers/default.nix b/pkgs/development/python-modules/whispers/default.nix
index 5ef1db19246b..ad550eafe520 100644
--- a/pkgs/development/python-modules/whispers/default.nix
+++ b/pkgs/development/python-modules/whispers/default.nix
@@ -13,6 +13,8 @@
   pytestCheckHook,
   pythonOlder,
   pyyaml,
+  wrapt,
+  semgrep,
   setuptools,
 }:
 
@@ -35,6 +37,12 @@ buildPythonPackage rec {
       --replace-fail '"pytest-runner"' ""
   '';
 
+  pythonRelaxDeps = [
+    "lxml"
+    "pyyaml"
+    "semgrep"
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -46,6 +54,8 @@ buildPythonPackage rec {
     luhn
     lxml
     pyyaml
+    wrapt
+    semgrep
   ];
 
   nativeCheckInputs = [
@@ -53,7 +63,16 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # pinning tests highly sensitive to semgrep version
+    "tests/unit/plugins/test_semgrep.py"
+  ];
+
   preCheck = ''
+    # pinning test highly sensitive to semgrep version
+    substituteInPlace tests/unit/test_main.py \
+      --replace-fail '("--ast", 421),' ""
+
     # Some tests need the binary available in PATH
     export PATH=$out/bin:$PATH
   '';
