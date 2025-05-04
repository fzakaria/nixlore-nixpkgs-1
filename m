From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.help2man: disable broken test
Date: Sun, 04 May 2025 09:28:54 +0000
Message-ID: <404073.patch.c425e9606c64@nixpkgs.nixlore.dev>
In-Reply-To: <404073@nixpkgs.nixlore.dev>
References: <404073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404073/commits/c425e9606c64d338707df4637f007a085085f7bc
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/help2man/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/help2man/default.nix b/pkgs/development/python-modules/help2man/default.nix
index df9398fcb265..b5ad7c39a829 100644
--- a/pkgs/development/python-modules/help2man/default.nix
+++ b/pkgs/development/python-modules/help2man/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   pythonOlder,
   jinja2,
   setuptools-scm,
@@ -35,6 +36,13 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.13") [
+    # Checks the output of `help2man --help`.
+    # Broken since 3.13 due to changes in `argparse`.
+    # Upstream issue: https://github.com/Freed-Wu/help2man/issues/6
+    "test_help"
+  ];
+
   pythonImportsCheck = [ "help2man" ];
 
   meta = with lib; {
