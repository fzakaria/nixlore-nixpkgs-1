From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/29] python311Packages.pika-pool: modernize
Date: Mon, 12 Aug 2024 00:50:22 +0000
Message-ID: <334019.patch.47487997b86f@nixpkgs.nixlore.dev>
In-Reply-To: <334019@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019/commits/47487997b86f8e49902c2dd4efd5b27a2e8e8148
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pika-pool/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pika-pool/default.nix b/pkgs/development/python-modules/pika-pool/default.nix
index 42b52c525853..1a458de4076a 100644
--- a/pkgs/development/python-modules/pika-pool/default.nix
+++ b/pkgs/development/python-modules/pika-pool/default.nix
@@ -2,27 +2,28 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pika,
 }:
 
 buildPythonPackage rec {
   pname = "pika-pool";
   version = "0.1.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "f3985888cc2788cdbd293a68a8b5702a9c955db6f7b8b551aeac91e7f32da397";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py --replace "pika >=0.9,<0.11" "pika"
-  '';
+  pythonRelaxDeps = [ "pika" ];
+
+  build-system = [ setuptools ];
 
   # Tests require database connections
   doCheck = false;
 
-  propagatedBuildInputs = [ pika ];
+  dependencies = [ pika ];
   meta = with lib; {
     homepage = "https://github.com/bninja/pika-pool";
     license = licenses.bsdOriginal;
