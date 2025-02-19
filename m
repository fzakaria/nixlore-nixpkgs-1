From: "sid" <sid@portuus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.click: 8.1.7 -> 8.1.8
Date: Wed, 19 Feb 2025 16:16:28 +0000
Message-ID: <383420.patch.75db8049ead2@nixpkgs.nixlore.dev>
In-Reply-To: <383420@nixpkgs.nixlore.dev>
References: <383420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383420/commits/75db8049ead216e3ebb53dcda89e700dbaa6b0bf
X-GitHub-Login: sid115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/click/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
index cf69beff0401..3bbca08ab3cf 100644
--- a/pkgs/development/python-modules/click/default.nix
+++ b/pkgs/development/python-modules/click/default.nix
@@ -5,6 +5,8 @@
   fetchFromGitHub,
   importlib-metadata,
   pytestCheckHook,
+  flit-core,
+  colorama,
 
   # large-rebuild downstream dependencies and applications
   flask,
@@ -16,8 +18,8 @@
 
 buildPythonPackage rec {
   pname = "click";
-  version = "8.1.7";
-  format = "setuptools";
+  version = "8.1.8";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -25,10 +27,12 @@ buildPythonPackage rec {
     owner = "pallets";
     repo = "click";
     tag = version;
-    hash = "sha256-8YqIKRyw5MegnRwAO7YTCZateEFQFTH2PHpE8gTPTow=";
+    hash = "sha256-pAAqf8jZbDfVZUoltwIFpov/1ys6HSYMyw3WV2qcE/M=";
   };
 
-  propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  build-system = [ flit-core ];
+
+  propagatedBuildInputs = [ colorama ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -47,6 +51,10 @@ buildPythonPackage rec {
       ;
   };
 
+  pythonImportsCheck = [
+    "click"
+  ];
+
   meta = with lib; {
     homepage = "https://click.palletsprojects.com/";
     description = "Create beautiful command line interfaces in Python";
