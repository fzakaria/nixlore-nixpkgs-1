From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.lmtpd: disable on Python 3.12
Date: Tue, 21 May 2024 19:25:53 +0000
Message-ID: <313467.patch.bbe77ffdfaed@nixpkgs.nixlore.dev>
In-Reply-To: <313467@nixpkgs.nixlore.dev>
References: <313467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313467/commits/bbe77ffdfaedc10a95d0b1bc704d20cefdf7a5fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

smtpd will be removed in Python 3.12
---
 .../python-modules/lmtpd/default.nix          | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/lmtpd/default.nix b/pkgs/development/python-modules/lmtpd/default.nix
index 1924c93a3ea9..9c9d997bdd9d 100644
--- a/pkgs/development/python-modules/lmtpd/default.nix
+++ b/pkgs/development/python-modules/lmtpd/default.nix
@@ -1,20 +1,35 @@
-{ buildPythonPackage, fetchPypi, isPy3k, lib }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonAtLeast
+, pythonOlder
+, setuptools
+}:
 
 buildPythonPackage rec {
   pname = "lmtpd";
   version = "6.2.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = !isPy3k;
+  # smtpd will be removed in version 3.12
+  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2c6825d2ffa1de099440411a742f58e1b3e8deeb3345adcfd4c2c38d4baf62b3";
+    hash = "sha256-LGgl0v+h3gmUQEEadC9Y4bPo3uszRa3P1MLDjUuvYrM=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "lmtpd"
+  ];
+
   meta = with lib; {
-    homepage = "https://github.com/moggers87/lmtpd";
     description = "LMTP counterpart to smtpd in the Python standard library";
+    homepage = "https://github.com/moggers87/lmtpd";
     license = licenses.mit;
     maintainers = with maintainers; [ jluttine ];
   };
