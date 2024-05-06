From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.bitbox02: 6.2.0 -> 6.3.0
Date: Mon, 06 May 2024 18:50:22 +0000
Message-ID: <309617.patch.d85d3af4f929@nixpkgs.nixlore.dev>
In-Reply-To: <309617@nixpkgs.nixlore.dev>
References: <309617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309617/commits/d85d3af4f9295cc258744dd14c79b2552035deea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/digitalbitbox/bitbox02-firmware/blob/py-bitbox02-6.3.0/CHANGELOG.md
---
 .../python-modules/bitbox02/default.nix         | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/bitbox02/default.nix b/pkgs/development/python-modules/bitbox02/default.nix
index 7d6f89175608..02656be6319b 100644
--- a/pkgs/development/python-modules/bitbox02/default.nix
+++ b/pkgs/development/python-modules/bitbox02/default.nix
@@ -1,28 +1,33 @@
 { lib
-, buildPythonPackage
-, pythonOlder
-, fetchPypi
 , base58
+, buildPythonPackage
 , ecdsa
+, fetchPypi
 , hidapi
 , noiseprotocol
 , protobuf
+, pythonOlder
 , semver
+, setuptools
 , typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "bitbox02";
-  version = "6.2.0";
-  format = "setuptools";
+  version = "6.3.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zt4G45nJjtU2/tbYpCEgjaoA+Xtpe9g2OpQaxfMzCb8=";
+    hash = "sha256-0D+yIovlYw8dfDUeW+vcualbvmLs+IySkTpmHwk2meM=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     base58
     ecdsa
