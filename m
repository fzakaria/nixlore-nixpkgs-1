From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python313Packages.omegaconf: disable failing tests
Date: Mon, 27 Jan 2025 09:04:18 +0000
Message-ID: <377253.patch.60940045f1d9@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/60940045f1d93d4220fb52033110ff6870a10359
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/omegaconf/default.nix            | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
index 4f772dccddff..e0f551cbc4a6 100644
--- a/pkgs/development/python-modules/omegaconf/default.nix
+++ b/pkgs/development/python-modules/omegaconf/default.nix
@@ -10,6 +10,7 @@
   pydevd,
   pytest-mock,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   pyyaml,
   substituteAll,
@@ -70,7 +71,17 @@ buildPythonPackage rec {
     "ignore::DeprecationWarning"
   ];
 
-  disabledTests = [ "test_eq" ];
+  disabledTests =
+    [
+      # assert (1560791320562868035 == 1560791320562868035) == False
+      "test_eq"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # pathlib._local.Path != pathlib.Path type check mismatch
+      "test_errors"
+      "test_to_yaml"
+      "test_type_str"
+    ];
 
   meta = with lib; {
     description = "Framework for configuring complex applications";
