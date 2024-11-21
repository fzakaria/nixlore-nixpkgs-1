From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.translation-finder: 2.16 -> 2.19
Date: Thu, 21 Nov 2024 14:56:58 +0000
Message-ID: <357919.patch.95f32479887d@nixpkgs.nixlore.dev>
In-Reply-To: <357919@nixpkgs.nixlore.dev>
References: <357919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357919/commits/95f32479887d8d8b6329083b27af408891b3aa76
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WeblateOrg/translation-finder/blob/2.19/CHANGES.rst
---
 .../python-modules/translation-finder/default.nix   |  7 ++++---
 .../translation-finder/fix_tests.patch              | 13 -------------
 2 files changed, 4 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/translation-finder/default.nix b/pkgs/development/python-modules/translation-finder/default.nix
index 1341054331d8..44ab19f44e56 100644
--- a/pkgs/development/python-modules/translation-finder/default.nix
+++ b/pkgs/development/python-modules/translation-finder/default.nix
@@ -11,13 +11,14 @@
 
 buildPythonPackage rec {
   pname = "translation-finder";
-  version = "2.16";
+  version = "2.19";
 
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-a1C+j4Zo0DJ9BWDn5Zsu4zAftcUixfPktAWdqiFJpiU=";
+    pname = "translation_finder";
+    inherit version;
+    hash = "sha256-4eTPqI2VBKd5ECJk5mmgrKOaIwLCNhmwCx+jv8G+lwI=";
   };
 
   patches = [ ./fix_tests.patch ];
diff --git a/pkgs/development/python-modules/translation-finder/fix_tests.patch b/pkgs/development/python-modules/translation-finder/fix_tests.patch
index caf748a77130..dc7e87ddcb8d 100644
--- a/pkgs/development/python-modules/translation-finder/fix_tests.patch
+++ b/pkgs/development/python-modules/translation-finder/fix_tests.patch
@@ -10,16 +10,3 @@ index c3b020c..9be070d 100644
              ],
          )
  
-diff --git a/translation_finder/test_discovery.py b/translation_finder/test_discovery.py
-index 1a0ca40..14caa4f 100644
---- a/translation_finder/test_discovery.py
-+++ b/translation_finder/test_discovery.py
-@@ -945,6 +945,9 @@ class JSONDiscoveryTest(DiscoveryTestCase):
-                     "file_format": "json-nested",
-                     "template": "src/app/[locale]/_translations/en.json",
-                 },
-+                {'filemask': '*/app/[locale]/_translations/cs.json', 'file_format': 'json-nested'},
-+                {'filemask': '*/app/[locale]/_translations/de.json', 'file_format': 'json-nested'},
-+                {'filemask': '*/app/[locale]/_translations/en.json', 'file_format': 'json-nested'}
-             ],
-         )
