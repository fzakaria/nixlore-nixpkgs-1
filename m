From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.reflex: 0.6.8 -> 0.7.1
Date: Tue, 25 Feb 2025 21:28:27 +0000
Message-ID: <385098.patch.56c2a1ae628b@nixpkgs.nixlore.dev>
In-Reply-To: <385098@nixpkgs.nixlore.dev>
References: <385098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385098/commits/56c2a1ae628b7ea33dc4045dd7170b23bc7be6e9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.7.0
Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.7.1
---
 pkgs/development/python-modules/reflex/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 390e69d89946..7c9bb2caa14b 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -47,7 +47,7 @@
 
 buildPythonPackage rec {
   pname = "reflex";
-  version = "0.6.8";
+  version = "0.7.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     owner = "reflex-dev";
     repo = "reflex";
     tag = "v${version}";
-    hash = "sha256-fpFjVX48+FOnC3x7LT5DSXiUHpFLkD4gm/HGHZpS2ZY=";
+    hash = "sha256-KPReHngB2qop+rar2hHFVAwnB5W2/GQi3kAP2kQolL8=";
   };
 
   pythonRelaxDeps = [
@@ -133,10 +133,12 @@ buildPythonPackage rec {
     # flaky
     "test_preprocess" # KeyError: 'reflex___state____state'
     "test_send" # AssertionError: Expected 'post' to have been called once. Called 0 times.
+    # tries to pin the string of a traceback, doesn't account for ansi colors
+    "test_state_with_invalid_yield"
   ];
 
   disabledTestPaths = [
-    "benchmarks/"
+    "tests/benchmarks/"
     "tests/integration/"
   ];
 
