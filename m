From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.keras-preprocessing: remove
Date: Sun, 12 Jan 2025 07:48:32 +0000
Message-ID: <373129.patch.59fe6abb3318@nixpkgs.nixlore.dev>
In-Reply-To: <373129@nixpkgs.nixlore.dev>
References: <373129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373129/commits/59fe6abb331833df2deb560ff4a561dbe4b1afa3
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keras-preprocessing has been removed because it's abandoned since 2024
---
 .../keras-preprocessing/default.nix           | 49 -------------------
 .../python-modules/tensorflow/bin.nix         |  2 -
 .../python-modules/tensorflow/default.nix     |  3 --
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 5 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/keras-preprocessing/default.nix

diff --git a/pkgs/development/python-modules/keras-preprocessing/default.nix b/pkgs/development/python-modules/keras-preprocessing/default.nix
deleted file mode 100644
index 0e9b0bf5187f..000000000000
--- a/pkgs/development/python-modules/keras-preprocessing/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  numpy,
-  six,
-  scipy,
-  pillow,
-  pytest,
-  keras,
-}:
-
-buildPythonPackage rec {
-  pname = "keras-preprocessing";
-  version = "1.1.2";
-
-  src = fetchPypi {
-    pname = "Keras_Preprocessing";
-    inherit version;
-    sha256 = "add82567c50c8bc648c14195bf544a5ce7c1f76761536956c3d2978970179ef3";
-  };
-
-  propagatedBuildInputs = [
-    # required
-    numpy
-    six
-    # optional
-    scipy
-    pillow
-  ];
-
-  nativeCheckInputs = [
-    pytest
-    keras
-  ];
-
-  checkPhase = ''
-    py.test tests/
-  '';
-
-  # Cyclic dependency: keras-preprocessing's tests require Keras, which requires keras-preprocessing
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Easy data preprocessing and data augmentation for deep learning models";
-    homepage = "https://github.com/keras-team/keras-preprocessing";
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index 43a5a28c96ca..2ca3c4c1dc61 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -29,7 +29,6 @@
   cudaPackages,
   zlib,
   python,
-  keras-preprocessing,
   addDriverRunpath,
   astunparse,
   flatbuffers,
@@ -89,7 +88,6 @@ buildPythonPackage rec {
     wrapt
     tensorflow-estimator-bin
     tensorboard
-    keras-preprocessing
     h5py
   ] ++ lib.optional (!isPy3k) mock;
 
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index ac2430d1a2b6..0201564e683f 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -22,7 +22,6 @@
   packaging,
   setuptools,
   wheel,
-  keras-preprocessing,
   google-pasta,
   opt-einsum,
   astunparse,
@@ -197,7 +196,6 @@ let
     google-pasta
     grpcio
     h5py
-    keras-preprocessing
     numpy
     opt-einsum
     packaging
@@ -648,7 +646,6 @@ buildPythonPackage {
     google-pasta
     grpcio
     h5py
-    keras-preprocessing
     numpy
     opt-einsum
     packaging
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 64b4f90cc600..944a94884b37 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -325,6 +325,7 @@ mapAliases ({
   keepkey_agent = keepkey-agent; # added 2024-01-06
   Keras = keras; # added 2021-11-25
   keras-applications = throw "keras-applications has been removed because it's abandoned since 2022"; # added 2025-01-12
+  keras-preprocessing = throw "keras-preprocessing has been removed because it's abandoned since 2024"; # added 2025-01-12
   keyring_24 = throw "keyring_24 has been removed, use keyring instead"; # added 2025-01-01
   ldap = python-ldap; # added 2022-09-16
   lammps-cython = throw "lammps-cython no longer builds and is unmaintained"; # added 2021-07-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c493ac5f756..fbe1efea0984 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6945,8 +6945,6 @@ self: super: with self; {
 
   keras = callPackage ../development/python-modules/keras { };
 
-  keras-preprocessing = callPackage ../development/python-modules/keras-preprocessing { };
-
   kerberos = callPackage ../development/python-modules/kerberos { };
 
   keyboard = callPackage ../development/python-modules/keyboard { };
