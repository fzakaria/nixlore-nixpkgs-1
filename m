From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.six: 1.16.0 -> 1.17.0
Date: Wed, 04 Dec 2024 21:41:05 +0000
Message-ID: <361886.patch.481935520dc9@nixpkgs.nixlore.dev>
In-Reply-To: <361886@nixpkgs.nixlore.dev>
References: <361886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361886/commits/481935520dc99706211d672fa5d5e3cf232af8c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/benjaminp/six/compare/refs/tags/1.16.0...1.17.0

Changelog: https://github.com/benjaminp/six/blob/1.17.0/CHANGES
---
 .../development/python-modules/six/default.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/six/default.nix b/pkgs/development/python-modules/six/default.nix
index 89e77586339b..4eeb2129738e 100644
--- a/pkgs/development/python-modules/six/default.nix
+++ b/pkgs/development/python-modules/six/default.nix
@@ -1,22 +1,26 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   isPyPy,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "six";
-  version = "1.16.0";
+  version = "1.17.0";
+  pyproject = true;
 
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1e61c37477a1626458e36f7b1d82aa5c9b094fa4802892072e49de9c60c4c926";
+  src = fetchFromGitHub {
+    owner = "benjaminp";
+    repo = "six";
+    rev = "refs/tags/${version}";
+    hash = "sha256-tz99C+dz5xJhunoC45bl0NdSdV9NXWya9ti48Z/KaHY=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pytestFlagsArray =
