From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.devpi-common: add missing dependency
Date: Sun, 14 Jan 2024 06:03:46 +0000
Message-ID: <280872.patch.89cf670d3300@nixpkgs.nixlore.dev>
In-Reply-To: <280872@nixpkgs.nixlore.dev>
References: <280872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280872/commits/89cf670d33000b587d376621570aa79ccaf9f108
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://cache.nixos.org/log/dmwmpzvirbfg3crw0dpmzi82lb0dj1gd-python3.11-devpi-common-4.0.3.drv
Now devpi-server and devpi-client build again.
---
 pkgs/development/python-modules/devpi-common/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index d726dbe9831d..19b6b43f311f 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -3,6 +3,7 @@
 , setuptools
 , setuptools-changelog-shortener
 , requests
+, tomli
 , pytestCheckHook
 , lazy
 }:
@@ -27,6 +28,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     requests
     lazy
+    tomli
   ];
 
   nativeCheckInputs = [
