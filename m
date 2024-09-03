From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.orange-canvas-core: mark as broken on darwin
Date: Tue, 03 Sep 2024 07:23:23 +0000
Message-ID: <339192.patch.42d4d73b7e6f@nixpkgs.nixlore.dev>
In-Reply-To: <339192@nixpkgs.nixlore.dev>
References: <339192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339192/commits/42d4d73b7e6f9112fa709dc3d499e3eff6cf8cab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/orange-canvas-core/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
index 260be1e38626..523e4f857af2 100644
--- a/pkgs/development/python-modules/orange-canvas-core/default.nix
+++ b/pkgs/development/python-modules/orange-canvas-core/default.nix
@@ -24,6 +24,8 @@
   qt5,
   pytest-qt,
   pytestCheckHook,
+
+  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -91,5 +93,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/biolab/orange-canvas-core/releases/tag/${version}";
     license = [ lib.licenses.gpl3 ];
     maintainers = [ lib.maintainers.lucasew ];
+    # Segmentation fault during tests
+    broken = stdenv.isDarwin;
   };
 }
