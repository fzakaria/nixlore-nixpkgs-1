From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] mediastreamer: 5.2.111 -> 5.3.72
Date: Thu, 05 Jun 2025 22:40:13 +0000
Message-ID: <414360.patch.0725d84a4267@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/0725d84a4267b8a21fc8c4261f78919d8bac5b0b
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../libraries/mediastreamer/default.nix       | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/mediastreamer/default.nix b/pkgs/development/libraries/mediastreamer/default.nix
index b388622a959a..0d24e437bb90 100644
--- a/pkgs/development/libraries/mediastreamer/default.nix
+++ b/pkgs/development/libraries/mediastreamer/default.nix
@@ -21,11 +21,12 @@
   speex,
   srtp,
   stdenv,
+  sqlite,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mediastreamer2";
-  version = "5.2.111";
+  version = "5.3.72";
 
   dontWrapQtApps = true;
 
@@ -33,9 +34,9 @@ stdenv.mkDerivation rec {
     domain = "gitlab.linphone.org";
     owner = "public";
     group = "BC";
-    repo = pname;
-    rev = version;
-    hash = "sha256-Le52tsyzOpepmvb+GOGCPwwTriPUjhYpa6GM+y/6USA=";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    hash = "sha256-l3hLQixBviakKV9yzS+tBUpuvc+EJkP82/VgJbmeBW4=";
   };
 
   patches = [
@@ -48,8 +49,8 @@ stdenv.mkDerivation rec {
 
     # Port to ffmpeg 5.0 API
     (fetchpatch2 {
-      url = "https://salsa.debian.org/pkg-voip-team/linphone-stack/mediastreamer2/-/raw/4e7784802d2eac57dffe210c8c23e696f40ac6ec/debian/patches/ffmpeg_5_0_fixes.patch";
-      hash = "sha256-5ay4iVbx8IOX952HEFaKLBGKLRYUWRntufciApUVhh0=";
+      url = "https://salsa.debian.org/pkg-voip-team/linphone-stack/mediastreamer2/-/raw/debian/1%255.3.105+dfsg-5/debian/patches/0002-fix-build-ffmpeg5.patch?ref_type=tags";
+      hash = "sha256-65kWqbUmYZ6LA5PtzXqHEILfw9CtHxATF1TBoPQTJq0=";
     })
   ];
 
@@ -74,6 +75,7 @@ stdenv.mkDerivation rec {
     libv4l
     speex
     srtp
+    sqlite
 
     # Optional
     gsm # GSM audio codec
@@ -86,7 +88,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DENABLE_STATIC=NO" # Do not build static libraries
     "-DENABLE_QT_GL=ON" # Build necessary MSQOGL plugin for Linphone desktop
-    "-DCMAKE_C_FLAGS=-DGIT_VERSION=\"v${version}\""
+    "-DCMAKE_C_FLAGS=-DGIT_VERSION=\"v${finalAttrs.version}\""
     "-DENABLE_STRICT=NO" # Disable -Werror
     "-DENABLE_UNIT_TESTS=NO" # Do not build test executables
   ];
@@ -100,4 +102,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [ jluttine ];
   };
-}
+})
