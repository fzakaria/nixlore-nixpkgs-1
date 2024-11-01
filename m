From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pyscard: fix build
Date: Fri, 01 Nov 2024 10:15:30 +0000
Message-ID: <352828.patch.0341d4d423cf@nixpkgs.nixlore.dev>
In-Reply-To: <352828@nixpkgs.nixlore.dev>
References: <352828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352828/commits/0341d4d423cfe1f385087606d4e5f0459c08be0d
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscard/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyscard/default.nix b/pkgs/development/python-modules/pyscard/default.nix
index 4392b3cb6012..18909b698980 100644
--- a/pkgs/development/python-modules/pyscard/default.nix
+++ b/pkgs/development/python-modules/pyscard/default.nix
@@ -8,7 +8,7 @@
   pytestCheckHook,
   setuptools,
   stdenv,
-  swig,
+  swig-pypi,
 }:
 
 let
@@ -28,9 +28,12 @@ buildPythonPackage rec {
     hash = "sha256-wlw2QL1vfhXba8ok/URcd9M+F7Sa+ZtekV1w5X24owE=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    swig-pypi
+  ];
 
-  nativeBuildInputs = [ swig ] ++ lib.optionals (!withApplePCSC) [ pkg-config ];
+  nativeBuildInputs = [ ] ++ lib.optionals (!withApplePCSC) [ pkg-config ];
 
   buildInputs = if withApplePCSC then [ PCSC ] else [ pcsclite ];
 
