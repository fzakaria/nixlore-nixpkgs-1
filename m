From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] gpodder: Use the buildPythonPackage-provide local specification
Date: Thu, 20 Feb 2025 22:07:17 +0000
Message-ID: <383766.patch.e3d6fab83612@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/e3d6fab836121dfb30390e5521e00fad0ddf46eb
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove glibcLocale from nativeBuildInputs,
without which the package still builds.
---
 pkgs/by-name/gp/gpodder/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/gp/gpodder/package.nix b/pkgs/by-name/gp/gpodder/package.nix
index adad02f16cb7..738983a6322f 100644
--- a/pkgs/by-name/gp/gpodder/package.nix
+++ b/pkgs/by-name/gp/gpodder/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   gitUpdater,
-  glibcLocales,
   adwaita-icon-theme,
   gobject-introspection,
   gtk3,
@@ -35,7 +34,6 @@ python311Packages.buildPythonApplication rec {
   nativeBuildInputs = [
     intltool
     wrapGAppsHook3
-    glibcLocales
     gobject-introspection
   ];
 
@@ -73,10 +71,6 @@ python311Packages.buildPythonApplication rec {
     "share/dbus-1/services/org.gpodder.service"
   ];
 
-  preBuild = ''
-    export LC_ALL="en_US.UTF-8"
-  '';
-
   installCheckPhase = ''
     LC_ALL=C PYTHONPATH=src/:$PYTHONPATH pytest --ignore=tests --ignore=src/gpodder/utilwin32ctypes.py --doctest-modules src/gpodder/util.py src/gpodder/jsonconfig.py
     LC_ALL=C PYTHONPATH=src/:$PYTHONPATH pytest tests --ignore=src/gpodder/utilwin32ctypes.py --ignore=src/mygpoclient --cov=gpodder
