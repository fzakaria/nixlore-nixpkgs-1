From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fx2: migrate to pyproject-based build
Date: Sat, 29 Jun 2024 09:45:01 +0000
Message-ID: <323333.patch.335a6313d363@nixpkgs.nixlore.dev>
In-Reply-To: <323333@nixpkgs.nixlore.dev>
References: <323333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323333/commits/335a6313d3634922077cd0d795fdf40494157226
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fx2/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fx2/default.nix b/pkgs/development/python-modules/fx2/default.nix
index 52711cead2d0..b4ac80f835c2 100644
--- a/pkgs/development/python-modules/fx2/default.nix
+++ b/pkgs/development/python-modules/fx2/default.nix
@@ -1,9 +1,10 @@
 {
   lib,
   buildPythonPackage,
-  python,
   fetchFromGitHub,
   sdcc,
+  setuptools,
+  setuptools-scm,
   libusb1,
   crcmod,
 }:
@@ -11,7 +12,7 @@
 buildPythonPackage rec {
   pname = "fx2";
   version = "0.13";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "whitequark";
@@ -20,13 +21,22 @@ buildPythonPackage rec {
     hash = "sha256-PtWxjT+97+EeNMN36zOT1+ost/w3lRRkaON3Cl3dpp4=";
   };
 
-  nativeBuildInputs = [ sdcc ];
+  nativeBuildInputs = [
+    sdcc
+    setuptools
+    setuptools-scm
+  ];
 
   propagatedBuildInputs = [
     libusb1
     crcmod
   ];
 
+  postPatch = ''
+    substituteInPlace software/pyproject.toml \
+      --replace-fail 'setuptools~=67.0' 'setuptools'
+  '';
+
   preBuild = ''
     make -C firmware
     cd software
