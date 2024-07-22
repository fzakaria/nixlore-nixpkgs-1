From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.alpha-vantage: 2.3.1 -> 3.0.0
Date: Mon, 22 Jul 2024 12:58:01 +0000
Message-ID: <329149.patch.fdff445831f9@nixpkgs.nixlore.dev>
In-Reply-To: <329149@nixpkgs.nixlore.dev>
References: <329149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329149/commits/fdff445831f94cfd8b3ad70c1fb42830a0be9a2d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RomelTorres/alpha_vantage/compare/refs/tags/v2.3.1...v3.0.0

Changelog: https://github.com/RomelTorres/alpha_vantage/releases/tag/3.0.0
---
 .../python-modules/alpha-vantage/default.nix  | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/alpha-vantage/default.nix b/pkgs/development/python-modules/alpha-vantage/default.nix
index b68fc39bc137..3e39efa7d384 100644
--- a/pkgs/development/python-modules/alpha-vantage/default.nix
+++ b/pkgs/development/python-modules/alpha-vantage/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "alpha-vantage";
-  version = "2.3.1";
+  version = "3.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,10 +22,16 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "RomelTorres";
     repo = "alpha_vantage";
-    rev = "refs/tags/${version}";
-    hash = "sha256-DWnaLjnbAHhpe8aGUN7JaXEYC0ivWlizOSAfdvg33DM=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Ae9WqEsAjJcD62NZOPh6a49g1wY4KMswzixDAZEtWkw=";
   };
 
+  postPatch = ''
+    # Files are only linked
+    rm alpha_vantage/async_support/*
+    cp alpha_vantage/{cryptocurrencies.py,foreignexchange.py,techindicators.py,timeseries.py} alpha_vantage/async_support/
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -33,14 +39,19 @@ buildPythonPackage rec {
     requests
   ];
 
+  passthru.optional-dependencies = {
+    pandas = [
+      pandas
+    ];
+  };
+
   nativeCheckInputs = [
     aioresponses
     requests-mock
-    pandas
     pytestCheckHook
-  ];
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
-  # https://github.com/RomelTorres/alpha_vantage/issues/344
+  # Starting with 3.0.0 most tests require an API key
   doCheck = false;
 
   pythonImportsCheck = [ "alpha_vantage" ];
