From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python312Packages.inkex: fix build using numpy 2 support patch
Date: Wed, 04 Dec 2024 21:20:47 +0000
Message-ID: <361878.patch.497a93b67b04@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878/commits/497a93b67b04e2bb4abe511d37e4d19fb87c2931
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inkex/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/inkex/default.nix b/pkgs/development/python-modules/inkex/default.nix
index a623a9af873f..ae013099ba75 100644
--- a/pkgs/development/python-modules/inkex/default.nix
+++ b/pkgs/development/python-modules/inkex/default.nix
@@ -17,6 +17,7 @@
   gobject-introspection,
   pytestCheckHook,
   gtk3,
+  fetchpatch2,
 }:
 
 buildPythonPackage {
@@ -27,6 +28,16 @@ buildPythonPackage {
 
   inherit (inkscape) src;
 
+  patches = [
+    (fetchpatch2 {
+      name = "add-numpy-2-support.patch";
+      url = "https://gitlab.com/inkscape/extensions/-/commit/13ebc1e957573fea2c3360f676b0f1680fad395d.patch";
+      hash = "sha256-0n8L8dUaYYPBsmHlAxd60c5zqfK6NmXJfWZVBXPbiek=";
+      stripLen = 1;
+      extraPrefix = "share/extensions/";
+    })
+  ];
+
   nativeBuildInputs = [ poetry-core ];
 
   pythonRelaxDeps = [ "numpy" ];
