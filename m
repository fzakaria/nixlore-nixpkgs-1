From: =?utf-8?q?Francis_Gagn=C3=A9?= <fragag1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wxGTK32: Enable wxWebRequest
Date: Sun, 23 Jun 2024 23:42:39 +0000
Message-ID: <322061.patch.8d96cec26104@nixpkgs.nixlore.dev>
In-Reply-To: <322061@nixpkgs.nixlore.dev>
References: <322061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322061/commits/8d96cec26104d9ec7421589706e641ca428f8c55
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SLADE 3.2.6 uses wxWebRequest. Golly also uses it, and used to enable it
through an override. This commit enables it by default to reduce the
number of variants of wxGTK32 that need to be built.
---
 pkgs/development/libraries/wxwidgets/wxGTK32.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                  | 9 +--------
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
index 33351e28a7d8..84263f4c2f4e 100644
--- a/pkgs/development/libraries/wxwidgets/wxGTK32.nix
+++ b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, curl
 , expat
 , fetchFromGitHub
 , gst_all_1
@@ -70,6 +71,7 @@ stdenv.mkDerivation rec {
     zlib
     pcre2
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    curl
     gtk3
     libSM
     libXinerama
@@ -102,6 +104,7 @@ stdenv.mkDerivation rec {
     "--with-nanosvg"
     "--disable-rpath"
     "--enable-repro-build"
+    "--enable-webrequest"
     (if compat28 then "--enable-compat28" else "--disable-compat28")
     (if compat30 then "--enable-compat30" else "--disable-compat30")
   ] ++ lib.optional unicode "--enable-unicode"
@@ -109,6 +112,9 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--with-osx_cocoa"
     "--with-libiconv"
+    "--with-urlsession" # for wxWebRequest
+  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "--with-libcurl" # for wxWebRequest
   ] ++ lib.optionals withWebKit [
     "--enable-webview"
     "--enable-webviewwebkit"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e47759830715..450c314d2115 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17847,14 +17847,7 @@ with pkgs;
   gplates = libsForQt5.callPackage ../applications/science/misc/gplates { };
 
   golly = callPackage ../applications/science/misc/golly {
-    wxGTK = wxGTK32.overrideAttrs (x: {
-      configureFlags = x.configureFlags ++ [
-        "--enable-webrequest"
-      ];
-      buildInputs = x.buildInputs ++ [
-        curl
-      ];
-    });
+    wxGTK = wxGTK32;
   };
 
   megam = callPackage ../applications/science/misc/megam {
