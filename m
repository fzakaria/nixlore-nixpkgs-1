From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bcg: fix for Python 3.12
Date: Wed, 17 Jul 2024 12:02:08 +0000
Message-ID: <327897.patch.f09e2e88e86b@nixpkgs.nixlore.dev>
In-Reply-To: <327897@nixpkgs.nixlore.dev>
References: <327897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327897/commits/f09e2e88e86b7a744fafe78d67e2de4e7c48ead0
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes this package for python 3.12 due to removed distutils.
---
 pkgs/development/python-modules/bcg/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/bcg/default.nix b/pkgs/development/python-modules/bcg/default.nix
index 1855e95eddba..f0bf00086818 100644
--- a/pkgs/development/python-modules/bcg/default.nix
+++ b/pkgs/development/python-modules/bcg/default.nix
@@ -2,9 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   appdirs,
   click,
   click-log,
+  looseversion,
   paho-mqtt,
   pyaml,
   pyserial,
@@ -23,6 +25,13 @@ buildPythonPackage rec {
     sha256 = "2Yh5MeIv+BIxjoO9GOPqq7xTAFhyBvnxPy7DeO2FrkI=";
   };
 
+  patches = [
+    (fetchpatch { # https://github.com/hardwario/bch-gateway/pull/19
+      name = "bcg-fix-import-with-Python-3.12.patch";
+      url = "https://github.com/hardwario/bch-gateway/pull/19/commits/1314c892992d8914802b6c42602c39f6a1418fca.patch";
+      hash = "sha256-dNiBppXjPSMUe2yiiSc9gGbAc8l4mI41wWq+g7PkD/Y=";
+    })
+  ];
   postPatch = ''
     sed -ri 's/@@VERSION@@/${version}/g' \
       bcg/__init__.py setup.py
@@ -32,6 +41,7 @@ buildPythonPackage rec {
     appdirs
     click
     click-log
+    looseversion
     paho-mqtt
     pyaml
     pyserial
