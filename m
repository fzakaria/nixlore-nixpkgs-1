From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.tkinter: enable and make no-op
Date: Mon, 03 Feb 2025 12:31:20 +0000
Message-ID: <379087.patch.99f01c15faf8@nixpkgs.nixlore.dev>
In-Reply-To: <379087@nixpkgs.nixlore.dev>
References: <379087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379087/commits/99f01c15faf8cfffa4e51c11c015f31a308506cd
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyPy always includes the tkinter module without further setup.
---
 pkgs/development/python-modules/tkinter/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index e051bbf86d98..f1fe4d1a0b25 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -13,9 +13,8 @@ buildPythonPackage {
   src = py;
   format = "other";
 
-  disabled = isPyPy;
-
-  installPhase =
+  # tkinter is included in PyPy, making this package a no-op.
+  installPhase = lib.optionalString (!isPyPy) (
     ''
       # Move the tkinter module
       mkdir -p $out/${py.sitePackages}
@@ -26,7 +25,8 @@ buildPythonPackage {
       old_rpath=$(patchelf --print-rpath $out/${py.sitePackages}/_tkinter*)
       new_rpath=$(sed "s#${py}#${python}#g" <<< "$old_rpath" )
       patchelf --set-rpath $new_rpath $out/${py.sitePackages}/_tkinter*
-    '';
+    ''
+  );
 
   meta = py.meta // {
     # Based on first sentence from https://docs.python.org/3/library/tkinter.html
