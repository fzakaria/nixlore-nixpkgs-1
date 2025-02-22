From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.cirq-rigetti: fix build
Date: Sat, 22 Feb 2025 12:50:12 +0000
Message-ID: <384232.patch.81e35c1316d0@nixpkgs.nixlore.dev>
In-Reply-To: <384232@nixpkgs.nixlore.dev>
References: <384232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384232/commits/81e35c1316d0d0d9857233c51d2d278834a816c4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cirq-rigetti/default.nix   | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/cirq-rigetti/default.nix b/pkgs/development/python-modules/cirq-rigetti/default.nix
index 783569a95153..209089bcf6b3 100644
--- a/pkgs/development/python-modules/cirq-rigetti/default.nix
+++ b/pkgs/development/python-modules/cirq-rigetti/default.nix
@@ -1,13 +1,10 @@
 {
-  lib,
   buildPythonPackage,
   cirq-core,
-  fetchpatch2,
+  setuptools,
   pyquil,
-  pytestCheckHook,
-  pythonOlder,
   qcs-sdk-python,
-  setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -15,18 +12,6 @@ buildPythonPackage rec {
   pyproject = true;
   inherit (cirq-core) version src;
 
-  disabled = pythonOlder "3.10";
-
-  patches = [
-    # https://github.com/quantumlib/Cirq/pull/6734
-    (fetchpatch2 {
-      name = "fix-rigetti-check-for-aspen-family-device-kind.patch";
-      url = "https://github.com/quantumlib/Cirq/commit/dd395fb71fb7f92cfd34f008bf2a98fc70b57fae.patch";
-      stripLen = 1;
-      hash = "sha256-EWB2CfMS2+M3zNFX5PwFNtEBdgJkNVUVNd+I/E6n9kI=";
-    })
-  ];
-
   sourceRoot = "${src.name}/${pname}";
 
   pythonRelaxDeps = [ "pyquil" ];
