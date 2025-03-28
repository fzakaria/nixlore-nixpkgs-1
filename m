From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.peft: disable gpu tests on darwin
Date: Fri, 28 Mar 2025 02:08:24 +0000
Message-ID: <393885.patch.7ed831a2cd7d@nixpkgs.nixlore.dev>
In-Reply-To: <393885@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885/commits/7ed831a2cd7d9e76f2791edd0dba42857aaf3bcb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These depend on hardware present; and will fail if any MPS devices
exist.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/python-modules/peft/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/peft/default.nix b/pkgs/development/python-modules/peft/default.nix
index ad2727b4de94..c0acbfd1ac70 100644
--- a/pkgs/development/python-modules/peft/default.nix
+++ b/pkgs/development/python-modules/peft/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  stdenv,
 
   # build-system
   setuptools,
@@ -69,6 +70,11 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "tests" ];
 
+  # These tests fail when MPS devices are detected
+  disabledTests = lib.optional stdenv.isDarwin [
+    "gpu"
+  ];
+
   disabledTestPaths = [
     # ValueError: Can't find 'adapter_config.json'
     "tests/test_config.py"
