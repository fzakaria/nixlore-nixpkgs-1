From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] root: remove redundant cmake flags
Date: Thu, 02 May 2024 10:52:31 +0000
Message-ID: <308497.patch.35bbca41da0e@nixpkgs.nixlore.dev>
In-Reply-To: <308497@nixpkgs.nixlore.dev>
References: <308497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308497/commits/35bbca41da0ee1a12bb1aea631676f5d0e82bc7a
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit suggests to remove CMake flags that are the same as the
default in ROOT.

Many of these flags were useful in the past, but in the last years the
default built configuration of ROOT was improved and many toggles are
now unnecessary.

Removing the redundant flags makes it clearer what the differences of
the package to the default configuration are, and it's also more
future-proof in case flags get deprecated or removed.
---
 .../science/misc/root/default.nix             | 21 -------------------
 1 file changed, 21 deletions(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 6d6108a4360b..ba8911f5fc0f 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -151,40 +151,19 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-Drpath=ON"
     "-DCMAKE_INSTALL_BINDIR=bin"
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-Dbuiltin_llvm=OFF"
-    "-Dbuiltin_freetype=OFF"
-    "-Dbuiltin_gtest=OFF"
-    "-Dbuiltin_nlohmannjson=OFF"
-    "-Dbuiltin_openui5=ON"
     "-Dclad=OFF"
-    "-Ddavix=ON"
-    "-Ddcache=OFF"
     "-Dfail-on-missing=ON"
-    "-Dfftw3=OFF"
     "-Dfitsio=OFF"
-    "-Dfortran=OFF"
     "-Dgnuinstall=ON"
-    "-Dimt=ON"
-    "-Dgviz=OFF"
-    "-Dhttp=ON"
     "-Dmysql=OFF"
-    "-Dodbc=OFF"
-    "-Dopengl=ON"
     "-Dpgsql=OFF"
-    "-Dpythia8=OFF"
-    "-Droot7=ON"
     "-Dsqlite=OFF"
-    "-Dssl=ON"
-    "-Dtmva=ON"
     "-Dtmva-pymva=OFF"
     "-Dvdt=OFF"
-    "-Dwebgui=ON"
-    "-Dxml=ON"
-    "-Dxrootd=ON"
   ]
   ++ lib.optional (stdenv.cc.libc != null) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include"
   ++ lib.optionals stdenv.isDarwin [
