From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.docker-pycreds: fix and clean
Date: Sun, 20 Oct 2024 21:18:52 +0000
Message-ID: <350098.patch.b75088e1c4a2@nixpkgs.nixlore.dev>
In-Reply-To: <350098@nixpkgs.nixlore.dev>
References: <350098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350098/commits/b75088e1c4a2a9c44b299e0925407d8b2f860779
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docker-pycreds/default.nix | 33 ++++++++++++++-----
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/docker-pycreds/default.nix b/pkgs/development/python-modules/docker-pycreds/default.nix
index 16b8a420f4a7..ef6c2a1fb58f 100644
--- a/pkgs/development/python-modules/docker-pycreds/default.nix
+++ b/pkgs/development/python-modules/docker-pycreds/default.nix
@@ -1,28 +1,43 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
   six,
+  pythonAtLeast,
+  distutils,
 }:
 
 buildPythonPackage rec {
   pname = "docker-pycreds";
   version = "0.4.0";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "6ce3270bcaf404cc4c3e27e4b6c70d3521deae82fb508767870fdbf772d584d4";
+  src = fetchFromGitHub {
+    owner = "shin-";
+    repo = "dockerpy-creds";
+    rev = "refs/tags/${version}";
+    hash = "sha256-yYsMsRW6Bb8vmwT0mPjs0pRqBbznGtHnGb3JNHjLjys=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
+  dependencies =
+    [ six ]
+    ++ lib.optionals (pythonAtLeast "3.12") [
+      distutils
+    ];
+
+  pythonImportsCheck = [ "dockerpycreds" ];
+
   # require docker-credential-helpers binaries
   doCheck = false;
 
-  propagatedBuildInputs = [ six ];
-
-  meta = with lib; {
+  meta = {
     description = "Python bindings for the docker credentials store API";
     homepage = "https://github.com/shin-/dockerpy-creds";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
   };
 }
