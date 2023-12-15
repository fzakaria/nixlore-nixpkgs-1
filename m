From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pdoc: fix darwin
Date: Fri, 15 Dec 2023 19:28:44 +0000
Message-ID: <274521.patch.628e3e2921e4@nixpkgs.nixlore.dev>
In-Reply-To: <274521@nixpkgs.nixlore.dev>
References: <274521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274521/commits/628e3e2921e41e95b5e21ad86832e200039ff7f1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pdoc-pyo3-sample-library/default.nix     | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pdoc-pyo3-sample-library/default.nix b/pkgs/development/python-modules/pdoc-pyo3-sample-library/default.nix
index f02507574b9a..37fd1d1378dc 100644
--- a/pkgs/development/python-modules/pdoc-pyo3-sample-library/default.nix
+++ b/pkgs/development/python-modules/pdoc-pyo3-sample-library/default.nix
@@ -1,9 +1,11 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , rustPlatform
 , cargo
 , rustc
+, libiconv
 }:
 
 buildPythonPackage rec {
@@ -29,6 +31,10 @@ buildPythonPackage rec {
     rustc
   ];
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    libiconv
+  ];
+
   pythonImportsCheck = [ "pdoc_pyo3_sample_library" ];
 
   # no tests
