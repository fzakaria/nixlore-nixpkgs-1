From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.stytra: specify build-system
Date: Mon, 10 Feb 2025 01:33:53 +0000
Message-ID: <380781.patch.b39a906d9557@nixpkgs.nixlore.dev>
In-Reply-To: <380781@nixpkgs.nixlore.dev>
References: <380781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380781/commits/b39a906d9557e647f48916541440686e3a33a648
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stytra/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/stytra/default.nix b/pkgs/development/python-modules/stytra/default.nix
index 5af44d463921..21520a78aaa7 100644
--- a/pkgs/development/python-modules/stytra/default.nix
+++ b/pkgs/development/python-modules/stytra/default.nix
@@ -27,6 +27,7 @@
   qimage2ndarray,
   scikit-image,
   scipy,
+  setuptools,
   tables,
 }:
 
@@ -46,7 +47,9 @@ buildPythonPackage rec {
     ./0000-workaround-pyqtgraph.patch
   ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     opencv4
     pyqt5
     pyqtgraph
