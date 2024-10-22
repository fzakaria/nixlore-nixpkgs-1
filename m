From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sdbus-cpp_2: init at 2.0.0
Date: Tue, 22 Oct 2024 02:26:37 +0000
Message-ID: <350391.patch.7b01b810a65d@nixpkgs.nixlore.dev>
In-Reply-To: <350391@nixpkgs.nixlore.dev>
References: <350391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350391/commits/7b01b810a65df2ffd0dc8e13d6347fbc816c84df
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/sdbus-cpp/default.nix           | 106 ++++++++++--------
 pkgs/top-level/all-packages.nix               |   2 +-
 2 files changed, 63 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/libraries/sdbus-cpp/default.nix b/pkgs/development/libraries/sdbus-cpp/default.nix
index 16e9b4772659..94f56bd914f4 100644
--- a/pkgs/development/libraries/sdbus-cpp/default.nix
+++ b/pkgs/development/libraries/sdbus-cpp/default.nix
@@ -1,53 +1,71 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, expat
-, pkg-config
-, systemd
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  expat,
+  pkg-config,
+  systemdLibs,
 }:
+let
+  generic =
+    {
+      version,
+      rev ? "v${version}",
+      hash,
+    }:
+    stdenv.mkDerivation (finalAttrs: {
+      pname = "sdbus-cpp";
+      inherit version;
 
-stdenv.mkDerivation rec {
-  pname = "sdbus-cpp";
-  version = "1.5.0";
+      src = fetchFromGitHub {
+        owner = "kistler-group";
+        repo = "sdbus-cpp";
+        inherit rev hash;
+      };
 
-  src = fetchFromGitHub {
-    owner = "kistler-group";
-    repo = "sdbus-cpp";
-    rev = "v${version}";
-    hash = "sha256-oO8QNffwNI245AEPdutOGqxj4qyusZYK3bZWLh2Lcag=";
-  };
+      nativeBuildInputs = [
+        cmake
+        pkg-config
+      ];
 
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
+      buildInputs = [
+        expat
+        systemdLibs
+      ];
 
-  buildInputs = [
-    expat
-    systemd
-  ];
+      cmakeFlags = [
+        (lib.cmakeBool "BUILD_CODE_GEN" true)
+      ];
 
-  cmakeFlags = [
-    "-DBUILD_CODE_GEN=ON"
-  ];
+      meta = {
+        homepage = "https://github.com/Kistler-Group/sdbus-cpp";
+        changelog = "https://github.com/Kistler-Group/sdbus-cpp/blob/v${version}/ChangeLog";
+        description = "High-level C++ D-Bus library designed to provide easy-to-use yet powerful API";
+        longDescription = ''
+          sdbus-c++ is a high-level C++ D-Bus library for Linux designed to provide
+          expressive, easy-to-use API in modern C++.
+          It adds another layer of abstraction on top of sd-bus, a nice, fresh C
+          D-Bus implementation by systemd.
+          It's been written primarily as a replacement of dbus-c++, which currently
+          suffers from a number of (unresolved) bugs, concurrency issues and
+          inherent design complexities and limitations.
+        '';
+        license = lib.licenses.lgpl2Only;
+        maintainers = [ ];
+        platforms = lib.platforms.linux;
+        mainProgram = "sdbus-c++-xml2cpp";
+      };
+    });
+in
+{
+  sdbus-cpp = generic {
+    version = "1.5.0";
+    hash = "sha256-oO8QNffwNI245AEPdutOGqxj4qyusZYK3bZWLh2Lcag=";
+  };
 
-  meta = {
-    homepage = "https://github.com/Kistler-Group/sdbus-cpp";
-    changelog = "https://github.com/Kistler-Group/sdbus-cpp/blob/v${version}/ChangeLog";
-    description = "High-level C++ D-Bus library designed to provide easy-to-use yet powerful API";
-    longDescription = ''
-      sdbus-c++ is a high-level C++ D-Bus library for Linux designed to provide
-      expressive, easy-to-use API in modern C++.
-      It adds another layer of abstraction on top of sd-bus, a nice, fresh C
-      D-Bus implementation by systemd.
-      It's been written primarily as a replacement of dbus-c++, which currently
-      suffers from a number of (unresolved) bugs, concurrency issues and
-      inherent design complexities and limitations.
-    '';
-    license = lib.licenses.lgpl2Only;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "sdbus-c++-xml2cpp";
+  sdbus-cpp_2 = generic {
+    version = "2.0.0";
+    hash = "sha256-W8V5FRhV3jtERMFrZ4gf30OpIQLYoj2yYGpnYOmH2+g=";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 982de17fe824..513ad808652a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1906,7 +1906,7 @@ with pkgs;
 
   scarab = callPackage ../tools/games/scarab { };
 
-  sdbus-cpp = callPackage ../development/libraries/sdbus-cpp { };
+  inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
 
   sdlookup = callPackage ../tools/security/sdlookup { };
 
