From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] qt: fixate the linux version
Date: Thu, 24 Apr 2025 19:02:29 +0000
Message-ID: <401526.patch.fb14fab9778f@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/fb14fab9778f02a00194442a3b7193fa5b24e629
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building on Linux, the Qt build process includes
`CMAKE_SYSTEM_VERSION` in the resulting module description, which
defaults to the kernel version of the build host, breaking
reproducibility.

This change clears the `CMAKE_SYSTEM_VERSION` which is supported
by the build process and leaves out the version, giving us
reproducibility and avoiding increased rebuilds when the Linux
kernel is updated.

This is tracked upstream as QTBUG-136060
---
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 3 +++
 pkgs/development/libraries/qt-6/qtModule.nix               | 7 +++++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 9329008e29a6..7410132dd38f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -263,6 +263,9 @@ stdenv.mkDerivation rec {
       "-DQT_FEATURE_system_sqlite=ON"
       "-DQT_FEATURE_openssl_linked=ON"
       "-DQT_FEATURE_vulkan=ON"
+      # don't leak OS version into the final output
+      # https://bugreports.qt.io/browse/QTBUG-136060
+      "-DCMAKE_SYSTEM_VERSION="
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       "-DQT_FEATURE_sctp=ON"
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index d21056419477..e5089813c39a 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -39,8 +39,11 @@ stdenv.mkDerivation (
       ++ (args.propagatedBuildInputs or [ ]);
 
     cmakeFlags =
-      args.cmakeFlags or [ ]
-      ++ lib.optional stdenv.hostPlatform.isDarwin "-DQT_NO_XCODE_MIN_VERSION_CHECK=ON";
+      # don't leak OS version into the final output
+      # https://bugreports.qt.io/browse/QTBUG-136060
+      [ "-DCMAKE_SYSTEM_VERSION=" ]
+      ++ lib.optional stdenv.hostPlatform.isDarwin "-DQT_NO_XCODE_MIN_VERSION_CHECK=ON"
+      ++ args.cmakeFlags or [ ];
 
     moveToDev = false;
 
