From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.spacy: 3.7.6 -> 3.8.2
Date: Thu, 12 Sep 2024 00:30:53 +0000
Message-ID: <341277.patch.4c653c952a4d@nixpkgs.nixlore.dev>
In-Reply-To: <341277@nixpkgs.nixlore.dev>
References: <341277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341277/commits/4c653c952a4d15f09f3f01145e0a7719bdf3148e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/explosion/spaCy/releases/tag/release-v3.8.2
---
 pkgs/development/python-modules/spacy/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 03fffb27b8a4..df9004d483ff 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -36,21 +36,20 @@
 
 buildPythonPackage rec {
   pname = "spacy";
-  version = "3.7.6";
+  version = "3.8.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9AZcCqxcSLv7L/4ZHVXMszv7AFN2r71MzW1ek0FRTjQ=";
+    hash = "sha256-Szfr0lraQFmw3J4Ik+cN3l34NIUymgaO8EWA5wiSpl0=";
   };
 
   postPatch = ''
-    # thinc version 8.3.0 had no functional changes
-    # also see https://github.com/explosion/spaCy/issues/13607
+    # spaCy is compatible with NumPy v1 and v2
     substituteInPlace pyproject.toml setup.cfg \
-      --replace-fail "thinc>=8.2.2,<8.3.0" "thinc>=8.2.2,<8.4.0"
+      --replace-fail "numpy>=2.0.0,<2.1.0" numpy
   '';
 
   build-system = [
@@ -61,6 +60,10 @@ buildPythonPackage rec {
     thinc
   ];
 
+  pythonRelaxDeps = [
+    "thinc"
+  ];
+
   dependencies = [
     catalogue
     cymem
