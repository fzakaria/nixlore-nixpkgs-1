From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] wyoming-satellite: pin wyoming at 1.5.4
Date: Wed, 11 Dec 2024 16:52:45 +0000
Message-ID: <364274.patch.0a44f98cf32e@nixpkgs.nixlore.dev>
In-Reply-To: <364274@nixpkgs.nixlore.dev>
References: <364274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364274/commits/0a44f98cf32e87df7476106db163eea3b2a54248
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

API breaking in wyoming 1.6.0 and wyoming-satellite hasn't caught up.
---
 pkgs/by-name/wy/wyoming-satellite/package.nix | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-satellite/package.nix b/pkgs/by-name/wy/wyoming-satellite/package.nix
index d0083f748fe9..3a56ff6cf6d3 100644
--- a/pkgs/by-name/wy/wyoming-satellite/package.nix
+++ b/pkgs/by-name/wy/wyoming-satellite/package.nix
@@ -4,7 +4,22 @@
   fetchFromGitHub,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  python = python3Packages.python.override {
+    self = python;
+    packageOverrides = self: super: {
+      wyoming = super.wyoming.overridePythonAttrs (oldAttrs: rec {
+        version = "1.5.4";
+        src = fetchFromGitHub {
+          inherit (oldAttrs.src) owner repo;
+          tag = version;
+          hash = "sha256-gx9IbFkwR5fiFFAZTiQKzBbVBJ/RYz29sztgbvAEeRQ=";
+        };
+      });
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
   pname = "wyoming-satellite";
   version = "1.2.0";
   pyproject = true;
@@ -16,7 +31,7 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-KIWhWE9Qaxs72fJ1LRTkvk6QtpBJOFlmZv2od69O15g=";
   };
 
-  nativeBuildInputs = with python3Packages; [
+  build-system = with python.pkgs; [
     setuptools
   ];
 
@@ -25,7 +40,7 @@ python3Packages.buildPythonApplication rec {
     "zeroconf"
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python.pkgs; [
     pyring-buffer
     wyoming
     zeroconf
