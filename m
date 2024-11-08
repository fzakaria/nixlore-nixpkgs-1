From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python312Packages.ase: fix compatibility with numpy>=2
Date: Fri, 08 Nov 2024 22:48:45 +0000
Message-ID: <354627.patch.a31c91d2e045@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/a31c91d2e0451a43f66c658d1b30fc94a9cac619
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ase/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
index dbdcbce06753..b4670c9cac70 100644
--- a/pkgs/development/python-modules/ase/default.nix
+++ b/pkgs/development/python-modules/ase/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchPypi,
+  fetchpatch2,
   buildPythonPackage,
   isPy27,
   pythonAtLeast,
@@ -30,6 +31,16 @@ buildPythonPackage rec {
     hash = "sha256-kaKqMdib2QsO/f5KfoQmTzKCiyq/yfOOZeBBrXb+yK4=";
   };
 
+  patches = [
+    # https://gitlab.com/ase/ase/-/merge_requests/3400
+    (fetchpatch2 {
+      name = "numpy_2-compatibility.patch";
+      url = "https://gitlab.com/ase/ase/-/commit/5434193ad9dd2cb20a76b3d503fa2b50d7a8ed34.patch";
+      excludes = [ "pyproject.toml" ];
+      hash = "sha256-3hsyzYnFCrlZDT/jqJKKvj2UXjnjLU0U6PJqgOpA7CU=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
