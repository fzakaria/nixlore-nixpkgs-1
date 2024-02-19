From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] python312Packages.uncertainties: disable tests
Date: Mon, 19 Feb 2024 04:08:12 +0000
Message-ID: <289893.patch.24d4e25fa3c9@nixpkgs.nixlore.dev>
In-Reply-To: <289893@nixpkgs.nixlore.dev>
References: <289893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289893/commits/24d4e25fa3c974b7331f6f4b239ada8ca2cc4572
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib2to3 is not supported in setuptools since a longer time.
---
 pkgs/development/python-modules/uncertainties/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/uncertainties/default.nix b/pkgs/development/python-modules/uncertainties/default.nix
index 8299effe6f5e..040f37847617 100644
--- a/pkgs/development/python-modules/uncertainties/default.nix
+++ b/pkgs/development/python-modules/uncertainties/default.nix
@@ -1,5 +1,6 @@
 { lib, fetchPypi, buildPythonPackage
 , nose, numpy, future
+, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -13,6 +14,10 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ future ];
+
+  # uses removed lib2to3.tests
+  doCheck = pythonOlder "3.12";
+
   nativeCheckInputs = [ nose numpy ];
 
   checkPhase = ''
