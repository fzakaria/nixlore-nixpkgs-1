From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/30] enh(inputs): Add left X-libs
Date: Mon, 30 Jun 2025 15:14:25 +0000
Message-ID: <421273.patch.f171d17374ea@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/f171d17374ea25c99e54640ba1926429a734cca5
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index 3fdf14130a47..6e606de8c15d 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -20,7 +20,8 @@
   ## Needed for Compiling the native modules
   pkg-config,
   libsecret,
-  xorg,
+  libX11,
+  libxkbfile,
 
   ## Needed for Distribution
   makeWrapper,
@@ -39,6 +40,14 @@
   gtk3,
   pango,
   cairo,
+  # xorg one's
+  libXcomposite,
+  libXdamage,
+  libXext,
+  libXfixes,
+  libXrandr,
+  libxcb,
+
   libgbm,
   expat,
   libxkbcommon,
@@ -100,8 +109,8 @@ stdenv.mkDerivation rec {
     ## Needed for Compiling the native modules
     pkg-config
     libsecret
-    xorg.libxkbfile
-    xorg.libX11
+    libxkbfile
+    libX11
   ];
 
   buildInputs = [
@@ -116,6 +125,7 @@ stdenv.mkDerivation rec {
     pango
     cairo
     libX11  # DONE ABOVE
+    libxcb  # DONE ABOVE
     libXcomposite
     libXdamage
     libXext
@@ -123,7 +133,6 @@ stdenv.mkDerivation rec {
     libXrandr
     libgbm
     expat
-    libxcb  # DONE ABOVE
     libxkbcommon
 
     alsa-lib  # libasound
