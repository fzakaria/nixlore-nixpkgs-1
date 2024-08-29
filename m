From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.translation-finder: use pyproject = true
Date: Thu, 29 Aug 2024 16:18:15 +0000
Message-ID: <338217.patch.0c2e3b7e2bce@nixpkgs.nixlore.dev>
In-Reply-To: <338217@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217/commits/0c2e3b7e2bceaefdda217392ab55a6efe85ec2eb
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/translation-finder/default.nix        | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/translation-finder/default.nix b/pkgs/development/python-modules/translation-finder/default.nix
index c31c76413646..1341054331d8 100644
--- a/pkgs/development/python-modules/translation-finder/default.nix
+++ b/pkgs/development/python-modules/translation-finder/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   charset-normalizer,
   ruamel-yaml,
   weblate-language-data,
@@ -12,14 +13,17 @@ buildPythonPackage rec {
   pname = "translation-finder";
   version = "2.16";
 
+  pyproject = true;
+
   src = fetchPypi {
-    pname = "translation-finder";
-    inherit version;
+    inherit pname version;
     hash = "sha256-a1C+j4Zo0DJ9BWDn5Zsu4zAftcUixfPktAWdqiFJpiU=";
   };
 
   patches = [ ./fix_tests.patch ];
 
+  build-system = [ setuptools ];
+
   dependencies = [
     charset-normalizer
     ruamel-yaml
@@ -33,6 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Translation file finder for Weblate";
     homepage = "https://github.com/WeblateOrg/translation-finder";
+    changelog = "https://github.com/WeblateOrg/translation-finder/blob/${version}/CHANGES.rst";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ erictapen ];
   };
