From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencolorio: 2.4.2 -> 2.5.1
Date: Mon, 12 May 2025 23:16:10 +0000
Message-ID: <406607.patch.4656adf0cee9@nixpkgs.nixlore.dev>
In-Reply-To: <406607@nixpkgs.nixlore.dev>
References: <406607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406607/commits/4656adf0cee9ce9790df0856da7a09d66e1e86a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/opencolorio/default.nix           | 17 ++++++++---------
 .../libraries/opencolorio/line-numbers.patch    | 13 -------------
 2 files changed, 8 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/development/libraries/opencolorio/line-numbers.patch

diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
index 97bab2a6df9a..e22cb2794536 100644
--- a/pkgs/development/libraries/opencolorio/default.nix
+++ b/pkgs/development/libraries/opencolorio/default.nix
@@ -23,26 +23,25 @@
 
 stdenv.mkDerivation rec {
   pname = "opencolorio";
-  version = "2.4.2";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "OpenColorIO";
     rev = "v${version}";
-    hash = "sha256-+P7T8UZuQEVmsMykSWtUxg0vC7Sr4fQJpovCU5sKtsA=";
+    hash = "sha256-iI32dnGZdizLBOs7IQtmLUYMPWxadvWNeqZjy49AWb0=";
   };
 
-  patches = [
-    # Fix incorrect line number in test
-    ./line-numbers.patch
-  ];
-
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # these tests don't like being run headless on darwin. no builtin
     # way of skipping tests so this is what we're reduced to.
     substituteInPlace tests/cpu/Config_tests.cpp \
-      --replace 'OCIO_ADD_TEST(Config, virtual_display)' 'static void _skip_virtual_display()' \
-      --replace 'OCIO_ADD_TEST(Config, virtual_display_with_active_displays)' 'static void _skip_virtual_display_with_active_displays()'
+      --replace-fail 'OCIO_ADD_TEST(Config, virtual_display)' 'static void _skip_virtual_display()' \
+      --replace-fail 'OCIO_ADD_TEST(Config, virtual_display_with_active_displays)' 'static void _skip_virtual_display_with_active_displays()'
+
+    # can't just use /tmp like that on macos
+    substituteInPlace tests/cpu/UnitTestUtils.cpp \
+      --replace-fail '"/tmp"' '"'"$(mktemp -d)"'"'
   '';
 
   nativeBuildInputs = [ cmake ] ++ lib.optionals pythonBindings [ python3Packages.python ];
diff --git a/pkgs/development/libraries/opencolorio/line-numbers.patch b/pkgs/development/libraries/opencolorio/line-numbers.patch
deleted file mode 100644
index 21b6820b4f86..000000000000
--- a/pkgs/development/libraries/opencolorio/line-numbers.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/tests/cpu/fileformats/FileFormatCTF_tests.cpp b/tests/cpu/fileformats/FileFormatCTF_tests.cpp
-index 7a7ab67b..18c1f55e 100644
---- a/tests/cpu/fileformats/FileFormatCTF_tests.cpp
-+++ b/tests/cpu/fileformats/FileFormatCTF_tests.cpp
-@@ -1416,7 +1416,7 @@ OCIO_ADD_TEST(FileFormatCTF, difficult_xml_unknown_elements)
-             "(37): Unrecognized element 'just_ignore' where its parent is 'ProcessList' (8): Unknown element",
-             "(69): Unrecognized element 'just_ignore' where its parent is 'Description' (66)",
-             "(70): Unrecognized element 'just_ignore' where its parent is 'just_ignore' (69)",
--            "(75): Unrecognized element 'Matrix' where its parent is 'LUT1D' (43): 'Matrix' not allowed in this element",
-+            "(75): Unrecognized element 'Matrix' where its parent is 'LUT1D' (46): 'Matrix' not allowed in this element",
-             "(76): Unrecognized element 'Description' where its parent is 'Matrix' (75)",
-             "(77): Unrecognized element 'Array' where its parent is 'Matrix' (75)"
-         };
