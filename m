From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/30] enh: Remove libdrm, Use cups.lib instead of just cups
Date: Mon, 30 Jun 2025 15:14:37 +0000
Message-ID: <421273.patch.6c88a7e5091c@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/6c88a7e5091c019ff141d591451e3dfb510026f5
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index c82bcf1fd7c0..5d562b322880 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -33,7 +33,7 @@
   dbus,
   atk, # at-spi2-atk
   cups,
-  libdrm,
+  # libdrm,
   gtk3,
   pango,
   cairo,
@@ -111,12 +111,13 @@ stdenv.mkDerivation rec {
 
   ## Needed for autoPatchelf hook for linking libs with binaries
   buildInputs = [
+    # ffmpeg-headless.lib # Use bundled one
     nss # lib{nss3,nssutil3,smime3}
     nspr
     dbus
     atk # lib{atk,atkbridge,atspi}
-    cups
-    libdrm
+    cups.lib
+    # libdrm # Seems to exist already
     gtk3 # libgtk-3
     pango
     cairo
@@ -137,8 +138,6 @@ stdenv.mkDerivation rec {
     pulseaudio # libpulse
     flac
     libxslt
-
-    # libffmpeg  # Use the bundled one: $out/lib
   ];
 
   # https://www.electron.build/#quick-setup-guide
