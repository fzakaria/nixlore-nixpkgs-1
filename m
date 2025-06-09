From: "noiioiu" <noiioiu@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.tkinter-gl: use tkgl
Date: Mon, 09 Jun 2025 04:26:55 +0000
Message-ID: <415184.patch.89530810e6de@nixpkgs.nixlore.dev>
In-Reply-To: <415184@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184/commits/89530810e6de191e8937a43c17b2087e7aab22ec
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tkinter-gl/default.nix     | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
index d10c824380ee..a39a6d940d4d 100644
--- a/pkgs/development/python-modules/tkinter-gl/default.nix
+++ b/pkgs/development/python-modules/tkinter-gl/default.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  python,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools-scm,
   tkinter,
+  tkgl,
 }:
 
 buildPythonPackage rec {
@@ -18,10 +20,28 @@ buildPythonPackage rec {
     hash = "sha256-ObI8EEQ7mAOAuV6f+Ld4HH0xkFzqiAZqHDvzjwPA/wM";
   };
 
+  postPatch = ''
+    # Remove compiled TkGL, we compile it ourselves
+    rm -r src/tkinter_gl/tk
+    # Platform-specific directories are only necessary when using compiled TkGL
+    substituteInPlace src/tkinter_gl/__init__.py \
+      --replace-fail "pkg_dir = os.path.join(__path__[0], 'tk', sys.platform,)" \
+                     "pkg_dir = os.path.join(__path__[0], 'tk')"
+  '';
+
   build-system = [ setuptools-scm ];
 
   dependencies = [ tkinter ];
 
+  postInstall =
+    let
+      pkgDir = "$out/${python.sitePackages}/tkinter_gl/tk";
+    in
+    ''
+      mkdir -p ${pkgDir}
+      ln -s ${tkgl}/lib/Tkgl* ${pkgDir}
+    '';
+
   pythonImportsCheck = [ "tkinter_gl" ];
 
   meta = {
