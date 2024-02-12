From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "python311Packages.asn1crypto: 1.5.1 -> 1.5.1-unstable-2023.11.03"
Date: Mon, 12 Feb 2024 06:35:31 +0000
Message-ID: <288221.patch.d0183ef771b8@nixpkgs.nixlore.dev>
In-Reply-To: <288221@nixpkgs.nixlore.dev>
References: <288221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288221/commits/d0183ef771b8cf0b17b5df509567951747f692bf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6460425484debf3215bdf36841816e735904e0dc because it
breaks certomancer.
See https://github.com/MatthiasValvekens/certomancer/issues/12.
---
 .../python-modules/asn1crypto/default.nix     | 20 +++++--------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/asn1crypto/default.nix b/pkgs/development/python-modules/asn1crypto/default.nix
index 58bfe11458db..4822c5a16ac8 100644
--- a/pkgs/development/python-modules/asn1crypto/default.nix
+++ b/pkgs/development/python-modules/asn1crypto/default.nix
@@ -1,32 +1,22 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-
-# build-system
-, setuptools
-
-# tests
 , pytestCheckHook
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "asn1crypto";
-  version = "1.5.1-unstable-2023-11-03";
-  pyproject = true;
+  version = "1.5.1";
+  format = "setuptools";
 
   # Pulling from Github to run tests
   src = fetchFromGitHub {
     owner = "wbond";
     repo = "asn1crypto";
-    # https://github.com/wbond/asn1crypto/issues/269
-    rev = "b763a757bb2bef2ab63620611ddd8006d5e9e4a2";
-    hash = "sha256-11WajEDtisiJsKQjZMSd5sDog3DuuBzf1PcgSY+uuXY=";
+    rev = version;
+    hash = "sha256-M8vASxhaJPgkiTrAckxz7gk/QHkrFlNz7fFbnLEBT+M=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
