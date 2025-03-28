From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.msmart-ng: 2025.3.1 -> 2025.3.3
Date: Fri, 28 Mar 2025 13:41:23 +0000
Message-ID: <394007.patch.7605633c219a@nixpkgs.nixlore.dev>
In-Reply-To: <394007@nixpkgs.nixlore.dev>
References: <394007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394007/commits/7605633c219a4b3900b49cb1aaf3dafd562d80dc
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mill1000/midea-msmart/releases/tag/2025.3.2

https://github.com/mill1000/midea-msmart/releases/tag/2025.3.3

This also reverts the pep639 license format change in pyproject.toml
because setuptools has yet to implement pep639.
---
 .../python-modules/msmart-ng/default.nix         | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msmart-ng/default.nix b/pkgs/development/python-modules/msmart-ng/default.nix
index 0f01c755834f..8d1983474e18 100644
--- a/pkgs/development/python-modules/msmart-ng/default.nix
+++ b/pkgs/development/python-modules/msmart-ng/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   # build-system
   setuptools,
@@ -17,16 +18,27 @@
 
 buildPythonPackage rec {
   pname = "msmart-ng";
-  version = "2025.3.1";
+  version = "2025.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mill1000";
     repo = "midea-msmart";
     tag = version;
-    hash = "sha256-hTYqRJn/ixseHHezfTOG0UzdQmnpn4hACijYOMtwtT8=";
+    hash = "sha256-M8Gl6QXj0tRN7VFDhop47vINk8MeWSyCJ9bboo3j8Go=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # Revert <https://github.com/mill1000/midea-msmart/pull/209> until setuptools
+      # implements support for <https://peps.python.org/pep-0639/>.
+      name = "revert-pyproject-license-declaration-pep639-syntax.patch";
+      url = "https://github.com/mill1000/midea-msmart/commit/e5d6a982135e497c251095e421d3de4686f36056.patch?full_index=1";
+      hash = "sha256-+mxmFGZd04MZY2C5eo4k1lFoXsM8XyeJNazShnjAseE=";
+      revert = true;
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
