From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/40] simgrid: reformat with `nixpkgs-fmt`
Date: Sat, 02 Dec 2023 01:52:15 +0000
Message-ID: <271568.patch.b9f1e9899b5f@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/b9f1e9899b5fb0037e55cecafd4d204defa43898
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No changes needed to be made for this tool; it was already using elfutils.
---
 .../science/misc/simgrid/default.nix          | 34 ++++++++++++++-----
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
index a2b04e1877f8..04db635a63b3 100644
--- a/pkgs/applications/science/misc/simgrid/default.nix
+++ b/pkgs/applications/science/misc/simgrid/default.nix
@@ -1,10 +1,26 @@
-{ stdenv, lib, fetchFromGitLab, cmake, perl, python3, boost
-, fortranSupport ? false, gfortran
-, buildDocumentation ? false, fig2dev, ghostscript, doxygen
-, buildJavaBindings ? false, openjdk
-, buildPythonBindings ? true, python3Packages
-, modelCheckingSupport ? false, libunwind, libevent, elfutils # Inside elfutils: libelf and libdw
-, bmfSupport ? true, eigen
+{ stdenv
+, lib
+, fetchFromGitLab
+, cmake
+, perl
+, python3
+, boost
+, fortranSupport ? false
+, gfortran
+, buildDocumentation ? false
+, fig2dev
+, ghostscript
+, doxygen
+, buildJavaBindings ? false
+, openjdk
+, buildPythonBindings ? true
+, python3Packages
+, modelCheckingSupport ? false
+, libunwind
+, libevent
+, elfutils # Inside elfutils: libelf and libdw
+, bmfSupport ? true
+, eigen
 , minimalBindings ? false
 , debug ? false
 , optimize ? (!debug)
@@ -71,7 +87,7 @@ stdenv.mkDerivation rec {
   ];
   makeFlags = optional debug "VERBOSE=1";
 
-  # needed to run tests and to ensure correct shabangs in output scripts
+  # needed to run tests and to ensure correct shebangs in output scripts
   preBuild = ''
     patchShebangs ..
   '';
@@ -100,7 +116,7 @@ stdenv.mkDerivation rec {
     # manually install the python binding if requested.
     mkdir -p $python/lib/python${lib.versions.majorMinor python3.version}/site-packages/
     cp ./lib/simgrid.cpython*.so $python/lib/python${lib.versions.majorMinor python3.version}/site-packages/
-   '';
+  '';
 
   # improve debuggability if requested
   hardeningDisable = lib.optionals debug [ "fortify" ];
