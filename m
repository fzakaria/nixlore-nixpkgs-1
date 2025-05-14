From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnunet: fix and enable strictDeps
Date: Wed, 14 May 2025 14:05:23 +0000
Message-ID: <407026.patch.bc23ad9e8935@nixpkgs.nixlore.dev>
In-Reply-To: <407026@nixpkgs.nixlore.dev>
References: <407026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407026/commits/bc23ad9e89352335eb153d0e7cb81b5ab5204bb0
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/gnunet/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/gnunet/default.nix b/pkgs/applications/networking/p2p/gnunet/default.nix
index 9127c0af06c8..d50245b45021 100644
--- a/pkgs/applications/networking/p2p/gnunet/default.nix
+++ b/pkgs/applications/networking/p2p/gnunet/default.nix
@@ -12,6 +12,7 @@
 
   # runtime deps
   adns,
+  bashNonInteractive,
   curl,
   gettext,
   gmp,
@@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
-    libtool
+    gettext # msgfmt
     makeWrapper
     meson
     ninja
@@ -57,8 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     adns
+    bashNonInteractive
     curl
-    gettext
     gmp
     gnutls
     jansson
@@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libopus
     libpulseaudio
     libsodium
+    libtool
     libunistring
     libxml2
     ncurses
@@ -78,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ] ++ lib.optional postgresqlSupport libpq;
 
+  strictDeps = true;
+
   preConfigure = ''
     # Brute force: since nix-worker chroots don't provide
     # /etc/{resolv.conf,hosts}, replace all references to `localhost'
@@ -122,5 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ pstn ];
     platforms = lib.platforms.unix;
     changelog = "https://git.gnunet.org/gnunet.git/tree/ChangeLog?h=v${finalAttrs.version}";
+    # meson: "Can not run test applications in this cross environment." (for dane_verify_crt_raw)
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 })
