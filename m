From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.cirq-rigetti: fix build with qcs-sdk-python 0.20
Date: Wed, 18 Sep 2024 20:00:35 +0000
Message-ID: <342869.patch.0615b0638907@nixpkgs.nixlore.dev>
In-Reply-To: <342869@nixpkgs.nixlore.dev>
References: <342869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342869/commits/0615b0638907b733ad9cb15d5b164d32f1a2f030
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cirq-rigetti/default.nix           | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/cirq-rigetti/default.nix b/pkgs/development/python-modules/cirq-rigetti/default.nix
index d6848fe013a4..aaf29a81755c 100644
--- a/pkgs/development/python-modules/cirq-rigetti/default.nix
+++ b/pkgs/development/python-modules/cirq-rigetti/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   cirq-core,
+  fetchpatch2,
   lib,
   pytestCheckHook,
   attrs,
@@ -31,6 +32,16 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
+  patches = [
+    # https://github.com/quantumlib/Cirq/pull/6734
+    (fetchpatch2 {
+      name = "fix-rigetti-check-for-aspen-family-device-kind.patch";
+      url = "https://github.com/quantumlib/Cirq/commit/dd395fb71fb7f92cfd34f008bf2a98fc70b57fae.patch";
+      stripLen = 1;
+      hash = "sha256-EWB2CfMS2+M3zNFX5PwFNtEBdgJkNVUVNd+I/E6n9kI=";
+    })
+  ];
+
   sourceRoot = "${src.name}/${pname}";
 
   pythonRelaxDeps = [
