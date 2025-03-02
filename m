From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svxlink: 19.09.2 -> 24.02
Date: Sun, 02 Mar 2025 12:39:15 +0000
Message-ID: <386369.patch.4b538eba5fe9@nixpkgs.nixlore.dev>
In-Reply-To: <386369@nixpkgs.nixlore.dev>
References: <386369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386369/commits/4b538eba5fe9d26e9452e62f7f614e31b3abcd93
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/svxlink/default.nix | 25 +++++++++++----------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/radio/svxlink/default.nix b/pkgs/applications/radio/svxlink/default.nix
index 156ba4714762..400aed42ca4c 100644
--- a/pkgs/applications/radio/svxlink/default.nix
+++ b/pkgs/applications/radio/svxlink/default.nix
@@ -20,6 +20,7 @@
   tcl,
   doxygen,
   groff,
+  jsoncpp,
 }:
 
 let
@@ -39,13 +40,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "svxlink";
-  version = "19.09.2";
+  version = "24.02";
 
   src = fetchFromGitHub {
     owner = "sm0svx";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-riyFEuEmJ7+jYT3UoTTsMUwFdO3y5mjo4z0fcC3O8gY=";
+    repo = "svxlink";
+    tag = version;
+    hash = "sha256-QNm3LQ9RY24F/wmRuP+D2G5of1490YpZD9bp6dZErU0=";
   };
 
   cmakeFlags = [
@@ -54,6 +55,7 @@ stdenv.mkDerivation rec {
     "-DRTLSDR_INCLUDE_DIRS=${rtl-sdr}/include"
     "../src"
   ];
+
   dontWrapQtApps = true;
 
   nativeBuildInputs = [
@@ -77,25 +79,24 @@ stdenv.mkDerivation rec {
     rtl-sdr
     speex
     tcl
+    jsoncpp
   ];
 
   postInstall = ''
-    rm -f $out/share/applications/*
-    cp -v ${desktopItem}/share/applications/* $out/share/applications
-    mv $out/share/icons/link.xpm $out/share/icons/qtel.xpm
-
+    rm -rf $out/share/applications
+    ln -s ${desktopItem}/share/applications $out/share/applications
     wrapQtApp $out/bin/qtel
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Advanced repeater controller and EchoLink software";
     longDescription = ''
       Advanced repeater controller and EchoLink software for Linux including a
       GUI, Qtel - The Qt EchoLink client
     '';
     homepage = "http://www.svxlink.org/";
-    license = with licenses; [ gpl2 ];
-    maintainers = with maintainers; [ zaninime ];
-    platforms = platforms.linux;
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = with lib.maintainers; [ zaninime ];
+    platforms = lib.platforms.linux;
   };
 }
