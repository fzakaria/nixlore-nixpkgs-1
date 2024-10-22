From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python312Packages.biopandas: 0.5.0 -> 0.5.1
Date: Tue, 22 Oct 2024 00:13:19 +0000
Message-ID: <350376.patch.f72a1d85d134@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/f72a1d85d13413b193f9dd6e4a25d78c425d702c
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BioPandas/biopandas/compare/refs/tags/v0.5.0...v0.5.1

Changelog: https://github.com/BioPandas/biopandas/releases/tag/v0.5.1
---
 .../python-modules/biopandas/default.nix      | 21 ++-----------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/biopandas/default.nix b/pkgs/development/python-modules/biopandas/default.nix
index fcb3bbe926d1..49808c6ee686 100644
--- a/pkgs/development/python-modules/biopandas/default.nix
+++ b/pkgs/development/python-modules/biopandas/default.nix
@@ -8,37 +8,20 @@
   numpy,
   pandas,
   pytestCheckHook,
-  fetchpatch2,
 }:
 
 buildPythonPackage rec {
   pname = "biopandas";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BioPandas";
     repo = "biopandas";
     rev = "refs/tags/v${version}";
-    hash = "sha256-1c78baBBsDyvAWrNx5mZI/Q75wyXv0DAwAdWm3EwX/I=";
+    hash = "sha256-dUeGjDDz9VA1NrFLGKy0ebaa+MU4c1tHi5YYkAspLRk=";
   };
 
-  patches = [
-    # Needed for below patch to apply properly
-    (fetchpatch2 {
-      name = "deprecate-mmtf-parsing.patch";
-      url = "https://github.com/BioPandas/biopandas/commit/7a1517dbe76f2c70da8edb35f90c9fa69254e726.patch?full_index=1";
-      hash = "sha256-RFtXFqUYl8GnZ319HsBwx5SUbfUDnR66Ppakdvtg/wI=";
-    })
-    # Remove nose as a dependency.
-    (fetchpatch2 {
-      name = "remove-nose.patch";
-      url = "https://github.com/BioPandas/biopandas/commit/67aa2f237c70c826cd9ab59d6ae114582da2112f.patch?full_index=1";
-      hash = "sha256-fVl57/vGuzlYX/MBZnma1ZFCVmIpjr1k8t3bUJnb/uI=";
-      excludes = [ "setup.py" ];
-    })
-  ];
-
   pythonRelaxDeps = [ "looseversion" ];
 
   build-system = [ setuptools ];
