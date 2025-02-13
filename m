From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.spectra: 0.0.11 -> 0.1.0
Date: Thu, 13 Feb 2025 22:06:56 +0000
Message-ID: <381875.patch.b872d76484b1@nixpkgs.nixlore.dev>
In-Reply-To: <381875@nixpkgs.nixlore.dev>
References: <381875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381875/commits/b872d76484b1c3c24616e909c340433ff01682c9
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main change : colormath -> colormath2
---
 .../python-modules/spectra/default.nix        | 23 +++++--------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
index f07c17a3bd16..8090bd49dd1f 100644
--- a/pkgs/development/python-modules/spectra/default.nix
+++ b/pkgs/development/python-modules/spectra/default.nix
@@ -1,40 +1,29 @@
 {
+  lib,
   buildPythonPackage,
-  colormath,
   fetchFromGitHub,
-  fetchpatch2,
-  lib,
-  pytestCheckHook,
   setuptools,
+  colormath2,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "spectra";
-  version = "0.0.11";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jsvine";
     repo = "spectra";
     tag = "v${version}";
-    hash = "sha256-4A2TWTxYqckJ3DX5cd2KN3KXcmO/lQdXmOEnGi76RsA=";
+    hash = "sha256-PS5p9IR3v6+Up5Fcq8mhkprVgXigD6PZUF4/6hbv7NI=";
   };
 
-  patches = [
-    # https://github.com/jsvine/spectra/pull/21
-    (fetchpatch2 {
-      name = "nose-to-pytest.patch";
-      url = "https://github.com/jsvine/spectra/commit/50037aba16dac4bf0fb7ffbd787d0e6b906e8a4b.patch";
-      hash = "sha256-cMoIbjRwcZjvhiIOcJR7NmIAOaqpr/e5eh9+sPGKqos=";
-      excludes = [ ".github/*" ];
-    })
-  ];
-
   build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [ colormath ];
+  dependencies = [ colormath2 ];
 
   nativeCheckInputs = [
     pytestCheckHook
