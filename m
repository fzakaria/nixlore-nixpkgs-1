From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.click-datetime: 0.2.0 -> 0.4.0
Date: Fri, 21 Feb 2025 01:35:06 +0000
Message-ID: <383808.patch.1d50dcd57199@nixpkgs.nixlore.dev>
In-Reply-To: <383808@nixpkgs.nixlore.dev>
References: <383808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383808/commits/1d50dcd57199c8658ef6c6c178e04d8edf3165e0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/click-contrib/click-datetime/compare/0.2.0...942964cf71b5c43a542e63e634c934ab29d3daf3
---
 .../python-modules/click-datetime/default.nix | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/click-datetime/default.nix b/pkgs/development/python-modules/click-datetime/default.nix
index 2203bfb82963..b5c2e3774f38 100644
--- a/pkgs/development/python-modules/click-datetime/default.nix
+++ b/pkgs/development/python-modules/click-datetime/default.nix
@@ -1,23 +1,27 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
+  poetry-core,
   click,
 }:
 
 buildPythonPackage rec {
   pname = "click-datetime";
-  version = "0.2.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "click-contrib";
-    repo = pname;
-    rev = version;
-    sha256 = "1yxagk4wd2h77nxml19bn2y26fv2xw2n9g981ls8mjy0g51ms3gh";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "click_datetime";
+    inherit version;
+    hash = "sha256-nzXtP6sT9VMiHOjFqJXlGF1zYJk8Ud1/hii5tPY2kws=";
   };
 
-  propagatedBuildInputs = [ click ];
+  build-system = [ poetry-core ];
+
+  pythonRemoveDeps = [ "wheel" ];
+
+  dependencies = [ click ];
 
   # no tests
   doCheck = false;
