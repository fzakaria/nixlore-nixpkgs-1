From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python313Packages.hypothesis: 6.124.1 -> 6.125.2
Date: Tue, 04 Feb 2025 23:33:18 +0000
Message-ID: <379441.patch.71b850c3ec2d@nixpkgs.nixlore.dev>
In-Reply-To: <379441@nixpkgs.nixlore.dev>
References: <379441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379441/commits/71b850c3ec2dc5ccc7f17dff077f73797d8a501e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hypothesis.readthedocs.io/en/latest/changes.html#v6-125-2
---
 pkgs/development/python-modules/hypothesis/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 7865b913a813..ceb79e3d04a0 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -13,6 +13,7 @@
   python,
   sortedcontainers,
   stdenv,
+  pythonAtLeast,
   pythonOlder,
   sphinxHook,
   sphinx-rtd-theme,
@@ -23,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "hypothesis";
-  version = "6.124.1";
+  version = "6.125.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -32,7 +33,7 @@ buildPythonPackage rec {
     owner = "HypothesisWorks";
     repo = "hypothesis";
     rev = "hypothesis-python-${version}";
-    hash = "sha256-d8uvkCiEASP5sF6kvuxqAss/KC0RNgG9n9ZdCcBTPCs=";
+    hash = "sha256-W+rTh9ymJTvq7KA4w8YrG6Z10tcfrtKGJ1MW716nVHs=";
   };
 
   # I tried to package sphinx-selective-exclude, but it throws
@@ -86,6 +87,9 @@ buildPythonPackage rec {
       "test_observability"
       "test_assume_has_status_reason"
       "test_observability_captures_stateful_reprs"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      "test_clean_source"
     ];
 
   pythonImportsCheck = [ "hypothesis" ];
