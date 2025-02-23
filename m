From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtbitcointrader: 1.40.43 -> 1.42.21
Date: Sun, 23 Feb 2025 00:41:47 +0000
Message-ID: <384380.patch.e5f58da3292c@nixpkgs.nixlore.dev>
In-Reply-To: <384380@nixpkgs.nixlore.dev>
References: <384380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384380/commits/e5f58da3292ca772bd7dbc0fc362f40cfb5ae679
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/qtbitcointrader/default.nix          | 32 +++++++++++--------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/qtbitcointrader/default.nix b/pkgs/applications/misc/qtbitcointrader/default.nix
index 89ed268ff5ce..7130e5e34e93 100644
--- a/pkgs/applications/misc/qtbitcointrader/default.nix
+++ b/pkgs/applications/misc/qtbitcointrader/default.nix
@@ -1,44 +1,48 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
-  qt5,
-  mkDerivation,
+  libsForQt5,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation (finalAttr: {
   pname = "qtbitcointrader";
-  version = "1.40.43";
+  version = "1.42.21";
 
   src = fetchFromGitHub {
     owner = "JulyIGHOR";
     repo = "QtBitcoinTrader";
-    rev = "v${version}";
-    sha256 = "sha256-u3+Kwn8KunYUpWCd55TQuVVfoSp8hdti93d6hk7Uqx8=";
+    tag = "v${finalAttr.version}";
+    hash = "sha256-u3+Kwn8KunYUpWCd55TQuVVfoSp8hdti93d6hk7Uqx8=";
   };
 
+  nativeBuildInputs = [ libsForQt5.wrapQtAppsHook ];
+
   buildInputs = [
-    qt5.qtbase
-    qt5.qtmultimedia
-    qt5.qtscript
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+    libsForQt5.qtscript
   ];
 
-  postUnpack = "sourceRoot=\${sourceRoot}/src";
+  sourceRoot = "${finalAttr.src.name}/src";
 
   configurePhase = ''
     runHook preConfigure
+
     qmake $qmakeFlags \
       PREFIX=$out \
       DESKTOPDIR=$out/share/applications \
       ICONDIR=$out/share/pixmaps \
       QtBitcoinTrader_Desktop.pro
+
     runHook postConfigure
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Bitcoin trading client";
     mainProgram = "QtBitcoinTrader";
     homepage = "https://centrabit.com/";
-    license = licenses.gpl3;
-    platforms = qt5.qtbase.meta.platforms;
+    license = lib.licenses.gpl3;
+    platforms = libsForQt5.qtbase.meta.platforms;
   };
-}
+})
