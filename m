From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.distorm3: disable on Python 3.12
Date: Wed, 22 May 2024 11:36:18 +0000
Message-ID: <313655.patch.577af7e6c337@nixpkgs.nixlore.dev>
In-Reply-To: <313655@nixpkgs.nixlore.dev>
References: <313655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313655/commits/577af7e6c3372bccc4f6040c9fa3f5f36cea5dbb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still uses distutils, gdabah/distorm#191
---
 pkgs/development/python-modules/distorm3/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/distorm3/default.nix b/pkgs/development/python-modules/distorm3/default.nix
index 3f3e017cb328..e6f3eb616337 100644
--- a/pkgs/development/python-modules/distorm3/default.nix
+++ b/pkgs/development/python-modules/distorm3/default.nix
@@ -2,9 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   pythonOlder,
   pytestCheckHook,
-  setuptools, 
+  setuptools,
   yasm,
 }:
 
@@ -13,7 +14,8 @@ buildPythonPackage rec {
   version = "3.5.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
+  # Still uses distutils, https://github.com/gdabah/distorm/issues/191
+  disabled = pythonOlder "3.5" || pythonAtLeast "3.12";
 
   src = fetchFromGitHub {
     owner = "gdabah";
