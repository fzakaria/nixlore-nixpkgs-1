From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: fix build
Date: Fri, 12 Jul 2024 16:24:12 +0000
Message-ID: <326595.patch.bfb000ff685c@nixpkgs.nixlore.dev>
In-Reply-To: <326595@nixpkgs.nixlore.dev>
References: <326595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326595/commits/bfb000ff685cbbefb5433eace6e2d3652118d0c7
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert to Python 3.11 for shiboken2

Fixes #325832
---
 pkgs/by-name/fr/freecad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 0e50640be212..b0146582b1a3 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -21,7 +21,7 @@
 , ode
 , opencascade-occt_7_6
 , pkg-config
-, python3Packages
+, python311Packages
 , runCommand  # for passthru.tests
 , spaceNavSupport ? stdenv.isLinux
 , stdenv
@@ -34,7 +34,7 @@
 
 let
   opencascade-occt = opencascade-occt_7_6;
-  boost = python3Packages.boost;
+  boost = python311Packages.boost;
   inherit (libsForQt5)
     qtbase
     qttools
@@ -43,7 +43,7 @@ let
     qtxmlpatterns
     soqt
     wrapQtAppsHook;
-  inherit (python3Packages)
+  inherit (python311Packages)
     gitpython
     matplotlib
     pivy
