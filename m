From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] signal-desktop.ringrtc: use cubeb from nixpkgs
Date: Sun, 18 May 2025 21:33:38 +0000
Message-ID: <408510.patch.eead148a3b84@nixpkgs.nixlore.dev>
In-Reply-To: <408510@nixpkgs.nixlore.dev>
References: <408510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408510/commits/eead148a3b84189591d70cf3447fc6a1bd65202b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/si/signal-desktop/ringrtc.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/signal-desktop/ringrtc.nix b/pkgs/by-name/si/signal-desktop/ringrtc.nix
index 13be50c38e60..9c2cb97be71c 100644
--- a/pkgs/by-name/si/signal-desktop/ringrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/ringrtc.nix
@@ -5,8 +5,19 @@
   cmake,
   protobuf,
   webrtc,
+  pkg-config,
+  cubeb,
+  libpulseaudio,
 }:
-
+let
+  cubeb' = cubeb.override {
+    alsaSupport = false;
+    pulseSupport = true;
+    jackSupport = false;
+    sndioSupport = false;
+    buildSharedLibs = false;
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ringrtc";
   version = "2.51.0";
@@ -28,12 +39,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doCheck = false;
 
+  env = {
+    LIBCUBEB_SYS_USE_PKG_CONFIG = 1;
+    LIBCUBEB_STATIC = 1;
+  };
+
   nativeBuildInputs = [
     protobuf
     cmake
+    pkg-config
   ];
   buildInputs = [
     webrtc
+    cubeb'
+    libpulseaudio
   ];
 
   meta = {
