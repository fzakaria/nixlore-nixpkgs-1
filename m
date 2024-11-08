From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python313Packages.django_4: disable failing test
Date: Fri, 08 Nov 2024 22:49:06 +0000
Message-ID: <354627.patch.19908dd50f6e@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/19908dd50f6e5eec156db7193032d99a0e3d776e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django/4.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/django/4.nix b/pkgs/development/python-modules/django/4.nix
index 3e79caf80134..ad174e933528 100644
--- a/pkgs/development/python-modules/django/4.nix
+++ b/pkgs/development/python-modules/django/4.nix
@@ -85,6 +85,13 @@ buildPythonPackage rec {
       # https://hydra.nixos.org/build/254630990
       substituteInPlace tests/view_tests/tests/test_debug.py \
         --replace-fail "test_files" "dont_test_files"
+    ''
+    + lib.optionalString (pythonAtLeast "3.13") ''
+      # Fixed CommandTypes.test_help_default_options_with_custom_arguments test on Python 3.13+.
+      # https://github.com/django/django/commit/3426a5c33c36266af42128ee9eca4921e68ea876
+      substituteInPlace tests/admin_scripts/tests.py --replace-fail \
+        "test_help_default_options_with_custom_arguments" \
+        "dont_test_help_default_options_with_custom_arguments"
     '';
 
   nativeBuildInputs = [ setuptools ];
