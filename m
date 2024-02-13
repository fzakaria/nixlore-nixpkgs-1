From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pytmx: 3.31 -> 3.32
Date: Tue, 13 Feb 2024 21:17:49 +0000
Message-ID: <288668.patch.df001468e892@nixpkgs.nixlore.dev>
In-Reply-To: <288668@nixpkgs.nixlore.dev>
References: <288668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288668/commits/df001468e8928d622154cb3e82311861827c976b
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest release was not tagged. However, the changes of the current
HEAD are part of the 3.32 release on PyPI. Thus, this commit was
referenced.
---
 .../python-modules/pytmx/default.nix          | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
index 77e3656e2f29..7d4588da7397 100644
--- a/pkgs/development/python-modules/pytmx/default.nix
+++ b/pkgs/development/python-modules/pytmx/default.nix
@@ -7,23 +7,31 @@
   pysdl2,
   pytestCheckHook,
   pythonOlder,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "pytmx";
-  version = "3.31";
-  format = "setuptools";
+  version = "3.32";
 
-  disabled = pythonOlder "3.7";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "bitcraft";
     repo = "PyTMX";
-    rev = "v${version}";
-    sha256 = "05v8zv06fymvgv332g48kcing4k4ncy2iwgpy1qmxrpin1avyynx";
+    # Latest release was not tagged. However, the changes of this commit - the
+    # current HEAD - are part of the 3.32 release on PyPI.
+    rev = "7af805bc916e666fdf7165d5d6ba4c0eddfcde18";
+    hash = "sha256-zRrMk812gAZoCAeYq4Uz/1RwJ0lJc7szyZ3IQDYZOd4=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
     pygame
     pyglet
     pysdl2
