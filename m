From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.requests: 2.31.0 -> 2.32.2
Date: Wed, 22 May 2024 08:26:52 +0000
Message-ID: <313599.patch.8f68f09d3b18@nixpkgs.nixlore.dev>
In-Reply-To: <313599@nixpkgs.nixlore.dev>
References: <313599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313599/commits/8f68f09d3b189b4e073b9766a1577f9cfdc61f6c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/psf/requests/blob/v2.32.2/HISTORY.md

Fixes CVE-2024-35195
---
 pkgs/development/python-modules/requests/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index ef4526a70918..7498ac9eb3ab 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -13,23 +13,26 @@
   pytest-xdist,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
   urllib3,
 }:
 
 buildPythonPackage rec {
   pname = "requests";
-  version = "2.31.0";
-  format = "setuptools";
+  version = "2.32.2";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   __darwinAllowLocalNetworking = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-lCxadY+Y15Dq7Ropy27vx/+w0c968Fw9J5Flbb1q0eE=";
+    hash = "sha256-3ZUf9ezz47OqJrQHA7p3SV2rQdqDmucu88jl2OJDMok=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [
     brotlicffi
     certifi
