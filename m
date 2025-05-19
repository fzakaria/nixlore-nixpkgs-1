From: "Erik Tollerud" <erik.tollerud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freecad: enable netgen support
Date: Mon, 19 May 2025 02:30:03 +0000
Message-ID: <408577.patch.625fa1c2703f@nixpkgs.nixlore.dev>
In-Reply-To: <408577@nixpkgs.nixlore.dev>
References: <408577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408577/commits/625fa1c2703f86fdcd5864db546eaafe16589061
X-GitHub-Login: eteq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

netgen and the FEM plugin's use of it wasn't being built, causing the
FEM plugin to fail  (#382847). This commit explicitly turns on them on
and adds netgen as a dependency.

Co-authored-by: Michael Leuchtenburg <michael@slashhome.org>
---
 pkgs/by-name/fr/freecad/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index cd3e21f4533d..0f772a389cf2 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -18,6 +18,7 @@
   libXmu,
   medfile,
   mpi,
+  netgen,
   ninja,
   ode,
   opencascade-occt_7_6,
@@ -78,6 +79,7 @@ freecad-utils.makeCustomizable (
       [
         cmake
         ninja
+        netgen
         pkg-config
         gfortran
         wrapGAppsHook3
@@ -104,6 +106,7 @@ freecad-utils.makeCustomizable (
         matplotlib
         medfile
         mpi
+        netgen
         ode
         opencamlib
         pivy
@@ -163,6 +166,9 @@ freecad-utils.makeCustomizable (
         "-DBUILD_FLAT_MESH:BOOL=ON"
         "-DINSTALL_TO_SITEPACKAGES=OFF"
         "-DFREECAD_USE_PYBIND11=ON"
+        "-DBUILD_NETGEN=ON"
+        "-DBUILD_FEM_NETGEN=ON"
+
       ]
       ++ lib.optionals (qtVersion == 5) [
         "-DBUILD_QT5=ON"
