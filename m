From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] ilmbase: remove
Date: Sat, 06 Jan 2024 03:19:49 +0000
Message-ID: <279061.patch.7efc76f2a065@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061/commits/7efc76f2a0654ef104d745bb064747b2c3a3e68a
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/ilmbase/default.nix | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 2 files changed, 39 deletions(-)
 delete mode 100644 pkgs/development/libraries/ilmbase/default.nix

diff --git a/pkgs/development/libraries/ilmbase/default.nix b/pkgs/development/libraries/ilmbase/default.nix
deleted file mode 100644
index 219d961f9f96..000000000000
--- a/pkgs/development/libraries/ilmbase/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ stdenv
-, lib
-, buildPackages
-, cmake
-, openexr
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ilmbase";
-  version = lib.getVersion openexr;
-
-  # the project no longer provides separate tarballs. We may even want to merge
-  # the ilmbase package into openexr in the future.
-  inherit (openexr) src patches;
-
-  outputs = [ "out" "dev" ];
-
-  nativeBuildInputs = [ cmake ];
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  # fails 1 out of 1 tests with
-  # "lt-ImathTest: testBoxAlgo.cpp:892: void {anonymous}::boxMatrixTransform(): Assertion `b21 == b2' failed"
-  # at least on i686. spooky!
-  doCheck = stdenv.isx86_64;
-
-  preConfigure = ''
-    # Need to cd after patches for openexr patches to apply.
-    cd IlmBase
-  '';
-
-  meta = with lib; {
-    description = " A library for 2D/3D vectors and matrices and other mathematical objects, functions and data types for computer graphics";
-    homepage = "https://www.openexr.com/";
-    license = licenses.bsd3;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a353ecb7a85b..39f11644a92b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22140,8 +22140,6 @@ with pkgs;
 
   ilbc = callPackage ../development/libraries/ilbc { };
 
-  ilmbase = callPackage ../development/libraries/ilmbase { };
-
   imgui = callPackage ../development/libraries/imgui { };
 
   imtui = callPackage ../development/libraries/imtui { };
