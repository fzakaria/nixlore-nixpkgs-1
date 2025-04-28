From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] poedit: enable cld2 and cpprest
Date: Mon, 28 Apr 2025 10:31:39 +0000
Message-ID: <402497.patch.118621aa22ae@nixpkgs.nixlore.dev>
In-Reply-To: <402497@nixpkgs.nixlore.dev>
References: <402497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402497/commits/118621aa22aed72d5f239691e030a5efcbd2086b
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poedit/package.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/po/poedit/package.nix b/pkgs/by-name/po/poedit/package.nix
index 67222226a242..3f42aaef445c 100644
--- a/pkgs/by-name/po/poedit/package.nix
+++ b/pkgs/by-name/po/poedit/package.nix
@@ -8,7 +8,7 @@
   gettext,
   pkg-config,
   wxGTK32,
-  boost,
+  boost177,
   icu,
   lucenepp,
   asciidoc,
@@ -20,6 +20,9 @@
   nlohmann_json,
   hicolor-icon-theme,
   wrapGAppsHook3,
+  cld2,
+  cpprest,
+  libsecret,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +43,7 @@ stdenv.mkDerivation rec {
     wrapGAppsHook3
     libxslt
     xmlto
-    boost
+    boost177
     libtool
     pkg-config
   ];
@@ -54,21 +57,26 @@ stdenv.mkDerivation rec {
     gtk3
     gtkspell3
     hicolor-icon-theme
+    cld2
+    cpprest
+    libsecret
   ];
 
   propagatedBuildInputs = [ gettext ];
 
-  preConfigure = "
+  preConfigure = ''
     patchShebangs bootstrap
     ./bootstrap
-  ";
+
+    configureFlagsArray+=(
+      "CPPFLAGS=-I${nlohmann_json}/include/nlohmann/ -I${cpprest}/include/"
+    )
+  '';
 
   configureFlags = [
-    "--without-cld2"
-    "--without-cpprest"
-    "--with-boost-libdir=${boost.out}/lib"
-    "CPPFLAGS=-I${nlohmann_json}/include/nlohmann/"
+    "--with-boost-libdir=${boost177.out}/lib"
     "LDFLAGS=-llucene++"
+    "--with-cpprest"
   ];
 
   preFixup = ''
