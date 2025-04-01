From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.json-merge-patch: 0.2 -> 0.3.0
Date: Tue, 01 Apr 2025 12:02:36 +0000
Message-ID: <395156.patch.145937775087@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/1459377750876cdbf78bd831eeef8ddabe80bbcf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 .../json-merge-patch/default.nix              | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/json-merge-patch/default.nix b/pkgs/development/python-modules/json-merge-patch/default.nix
index 8e7bce50297e..3562eb6f743e 100644
--- a/pkgs/development/python-modules/json-merge-patch/default.nix
+++ b/pkgs/development/python-modules/json-merge-patch/default.nix
@@ -2,28 +2,21 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "json-merge-patch";
-  version = "0.2";
-  format = "setuptools";
+  version = "0.3.0";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "09898b6d427c08754e2a97c709cf2dfd7e28bd10c5683a538914975eab778d39";
+    pname = "json_merge_patch";
+    inherit version;
+    sha256 = "sha256-SgItePwvCctJ2Wxkbvw4DTterStcfaviLDkowsLpxOA=";
   };
 
-  patches = [
-    # This prevented tests from running (was using a relative import)
-    # https://github.com/OpenDataServices/json-merge-patch/pull/1
-    (fetchpatch {
-      name = "fully-qualified-json-merge-patch-import-on-tests";
-      url = "https://patch-diff.githubusercontent.com/raw/OpenDataServices/json-merge-patch/pull/1.patch";
-      sha256 = "1k6xsrxsmz03nwcqsf4gf0zsfnl2r20n83npic8z6bqlpl4lidl4";
-    })
-  ];
+  build-system = [ setuptools ];
 
   meta = with lib; {
     description = "JSON Merge Patch library";
