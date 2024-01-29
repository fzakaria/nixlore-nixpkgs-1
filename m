From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keras: 3.0.0 -> 3.0.4
Date: Mon, 29 Jan 2024 18:14:22 +0000
Message-ID: <284815.patch.1cf74289a6f6@nixpkgs.nixlore.dev>
In-Reply-To: <284815@nixpkgs.nixlore.dev>
References: <284815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284815/commits/1cf74289a6f6e6d36d328dd12250cf4c7ab1ccdc
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keras/default.nix          | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index b91925b574e6..9298284614b7 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -1,17 +1,24 @@
-{ lib, buildPythonPackage, fetchPypi
-, pytest, pytest-cov, pytest-xdist
-, six, numpy, scipy, pyyaml, h5py
-, keras-applications, keras-preprocessing
+{ lib
+, absl-py
+, buildPythonPackage
+, dm-tree
+, fetchPypi
+, h5py
+, numpy
+, pytest
+, pytest-cov
+, pytest-xdist
+, rich
 }:
 
 buildPythonPackage rec {
   pname = "keras";
-  version = "3.0.0";
+  version = "3.0.4";
   format = "wheel";
 
   src = fetchPypi {
     inherit format pname version;
-    hash = "sha256-/z8++iqlzBNLHYuFaTqrMlWLHZyGBjChP1iTTm0ckI0=";
+    hash = "sha256-V5E45mfZxl1eMN9HAXXyxtOfldwwjJ2CWVeodUWZOfk=";
     python = "py3";
     dist = "py3";
   };
@@ -23,13 +30,13 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    six pyyaml numpy scipy h5py
-    keras-applications keras-preprocessing
+    absl-py
+    dm-tree
+    h5py
+    numpy
+    rich
   ];
 
-  # Couldn't get tests working
-  doCheck = false;
-
   meta = with lib; {
     description = "Deep Learning library for Theano and TensorFlow";
     homepage = "https://keras.io";
