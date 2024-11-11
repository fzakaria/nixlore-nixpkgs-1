From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.qtbase: patch out fp.h for math.h
Date: Mon, 11 Nov 2024 07:09:33 +0000
Message-ID: <355140.patch.e93278abfd28@nixpkgs.nixlore.dev>
In-Reply-To: <355140@nixpkgs.nixlore.dev>
References: <355140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355140/commits/e93278abfd28bf51b106a862d6c20ef7995c0243
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the vendored png library includes fp.h rather than math.h when
TARGET_OS_MAC is set. clang-19, unlike clang-16, will set TARGET_OS_MAC
and thus will try to include the non-existing file fp.h.
---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index e3d52cf167ca..c96e20fd5699 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -165,6 +165,9 @@ stdenv.mkDerivation (finalAttrs: ({
         --replace-fail \
           'QMAKE_MACOSX_DEPLOYMENT_TARGET = 10.13' \
           "QMAKE_MACOSX_DEPLOYMENT_TARGET = $MACOSX_DEPLOYMENT_TARGET"
+
+      substituteInPlace src/3rdparty/libpng/pngpriv.h \
+        --replace-fail 'include <fp.h>' 'include <math.h>'
     '' else lib.optionalString libGLSupported ''
       sed -i mkspecs/common/linux.conf \
           -e "/^QMAKE_INCDIR_OPENGL/ s|$|${lib.getDev libGL}/include|" \
