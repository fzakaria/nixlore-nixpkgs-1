From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.numpy: remove reference to dev dependencies
Date: Sun, 24 Mar 2024 16:43:57 +0000
Message-ID: <298682.patch.a94ae393a441@nixpkgs.nixlore.dev>
In-Reply-To: <298682@nixpkgs.nixlore.dev>
References: <298682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298682/commits/a94ae393a4412a461c99649aff3a7bcc0c5140c7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index b3c80a49798c..6da468a54e85 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -12,6 +12,7 @@
 , gfortran
 , meson-python
 , mesonEmulatorHook
+, nukeReferences
 , pkg-config
 , xcbuild
 
@@ -94,6 +95,7 @@ in buildPythonPackage rec {
     cython_3
     gfortran
     meson-python
+    nukeReferences
     pkg-config
   ] ++ lib.optionals (stdenv.isDarwin) [
     xcbuild.xcrun
@@ -128,6 +130,10 @@ in buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    nuke-refs $out/${python.sitePackages}/numpy/__config__.py
+  '';
+
   nativeCheckInputs = [
     pytest-xdist
     pytestCheckHook
