From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python312Packages.ddt: disable tests
Date: Sat, 02 Dec 2023 03:28:53 +0000
Message-ID: <271586.patch.10590daa391c@nixpkgs.nixlore.dev>
In-Reply-To: <271586@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586/commits/10590daa391ca2cb0cccca37f470532a53749fda
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests rely on aiounittest, which is not compatible with Python 3.12
right now.
---
 pkgs/development/python-modules/ddt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ddt/default.nix b/pkgs/development/python-modules/ddt/default.nix
index ec48d55048ea..f0def3a3ad38 100644
--- a/pkgs/development/python-modules/ddt/default.nix
+++ b/pkgs/development/python-modules/ddt/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 
 # build-system
 , setuptools
@@ -27,6 +28,9 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  # aiounittest is not compatible with Python 3.12.
+  doCheck = pythonOlder "3.12";
+
   nativeCheckInputs = [
     aiounittest
     mock
