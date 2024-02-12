From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.asn1crypto: use pyproject = true
Date: Mon, 12 Feb 2024 06:35:32 +0000
Message-ID: <288221.patch.0f451f6e4a3c@nixpkgs.nixlore.dev>
In-Reply-To: <288221@nixpkgs.nixlore.dev>
References: <288221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288221/commits/0f451f6e4a3c998e47c323a33d5f88dd5a532c74
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/asn1crypto/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asn1crypto/default.nix b/pkgs/development/python-modules/asn1crypto/default.nix
index 4822c5a16ac8..54c0ba31b5c2 100644
--- a/pkgs/development/python-modules/asn1crypto/default.nix
+++ b/pkgs/development/python-modules/asn1crypto/default.nix
@@ -1,13 +1,18 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+
+# build system
+, setuptools
+
+# tests
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "asn1crypto";
   version = "1.5.1";
-  format = "setuptools";
+  pyproject = true;
 
   # Pulling from Github to run tests
   src = fetchFromGitHub {
@@ -17,6 +22,10 @@ buildPythonPackage rec {
     hash = "sha256-M8vASxhaJPgkiTrAckxz7gk/QHkrFlNz7fFbnLEBT+M=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
