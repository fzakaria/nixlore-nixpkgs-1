From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python311Packages.flufl-lock: 7.1.1 -> 8.0.2
Date: Fri, 03 Nov 2023 10:31:24 +0000
Message-ID: <265198.patch.e41e58e01f93@nixpkgs.nixlore.dev>
In-Reply-To: <265198@nixpkgs.nixlore.dev>
References: <265198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265198/commits/e41e58e01f93206f0e4cd4d58c5a379cc3f96d7d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/warsaw/flufl.lock/-/blob/8.0.2/docs/NEWS.rst
---
 pkgs/development/python-modules/flufl/lock.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/flufl/lock.nix b/pkgs/development/python-modules/flufl/lock.nix
index 8a3e391fee15..6fedcc3ad090 100644
--- a/pkgs/development/python-modules/flufl/lock.nix
+++ b/pkgs/development/python-modules/flufl/lock.nix
@@ -1,22 +1,22 @@
 { lib, buildPythonPackage, fetchPypi, pytestCheckHook, pythonOlder
 , atpublic, psutil, pytest-cov, sybil
-, pdm-pep517
+, pdm-backend
 }:
 
 buildPythonPackage rec {
   pname = "flufl-lock";
-  version = "7.1.1";
+  version = "8.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    pname = "flufl.lock";
+    pname = "flufl_lock";
     inherit version;
-    hash = "sha256-rxQXKzW7xYaHvQa3DRaT/Y1Iy/D/3n5RphjBSK4kBC0=";
+    hash = "sha256-YcckazTW5VRMih+k2uOW0Q4WzrIzcaMdsi4KKZPQFDI=";
   };
 
-  nativeBuildInputs = [ pdm-pep517 ];
+  nativeBuildInputs = [ pdm-backend ];
   propagatedBuildInputs = [ atpublic psutil ];
   nativeCheckInputs = [ pytestCheckHook pytest-cov sybil ];
 
