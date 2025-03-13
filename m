From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python313Packages.types-lxml: 2024.12.13 -> 2025.03.04
Date: Thu, 13 Mar 2025 18:13:18 +0000
Message-ID: <389579.patch.643b1376801c@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/643b1376801cf83e0644f88e74e3c7d20e22f245
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/abelcheung/types-lxml/compare/refs/tags/2024.12.13...2025.03.04

Changelog: https://github.com/abelcheung/types-lxml/releases/tag/2025.03.04
---
 .../python-modules/types-lxml/default.nix     | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/types-lxml/default.nix b/pkgs/development/python-modules/types-lxml/default.nix
index df4ed0262b68..df8cc5976f63 100644
--- a/pkgs/development/python-modules/types-lxml/default.nix
+++ b/pkgs/development/python-modules/types-lxml/default.nix
@@ -5,29 +5,30 @@
   cssselect,
   fetchFromGitHub,
   html5lib,
+  hypothesis,
   lxml,
+  mypy,
   pdm-backend,
+  pook,
   pyright,
   pytestCheckHook,
-  pythonOlder,
   typeguard,
   types-beautifulsoup4,
+  types-html5lib,
   typing-extensions,
-  hypothesis,
+  urllib3,
 }:
 
 buildPythonPackage rec {
   pname = "types-lxml";
-  version = "2024.12.13";
+  version = "2025.03.04";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "abelcheung";
     repo = "types-lxml";
     tag = version;
-    hash = "sha256-iqIOwQIg6EB/m8FIoUzkvh1W0w4bKmS9zi4Z+5qlC+0=";
+    hash = "sha256-dA9sspqEChHarwk2LrK2F7Ehri2ffjOlGk3nj4KFsfU=";
   };
 
   build-system = [ pdm-backend ];
@@ -35,18 +36,25 @@ buildPythonPackage rec {
   dependencies = [
     cssselect
     types-beautifulsoup4
+    types-html5lib
     typing-extensions
   ];
 
+  optional-dependencies = {
+    mypy = [ mypy ];
+    pyright = [ pyright ];
+  };
+
   nativeCheckInputs = [
     beautifulsoup4
     html5lib
     hypothesis
     lxml
-    pyright
+    pook
     pytestCheckHook
     typeguard
-  ];
+    urllib3
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "lxml-stubs" ];
 
