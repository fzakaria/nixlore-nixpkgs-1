From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtwebengine: fix build on darwin
Date: Sun, 13 Jul 2025 09:53:04 +0000
Message-ID: <424794.patch.92425d1d70c7@nixpkgs.nixlore.dev>
In-Reply-To: <424794@nixpkgs.nixlore.dev>
References: <424794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424794/commits/92425d1d70c7f2615d4749a07541f6aae41af364
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9bef2747f7e8dbee9ab5de935fc1b511adb9789f)
---
 .../libraries/qt-6/modules/qtwebengine/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 710c53091de1..192f1138c0a6 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -153,8 +153,8 @@ qtModule {
         src/3rdparty/chromium/gpu/config/gpu_info_collector_linux.cc
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace cmake/Functions.cmake \
-        --replace "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
+      substituteInPlace cmake/QtToolchainHelpers.cmake \
+        --replace-fail "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
     '';
 
   cmakeFlags =
