From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5: add withSystemd option
Date: Fri, 09 May 2025 14:07:16 +0000
Message-ID: <405592.patch.945d83a08989@nixpkgs.nixlore.dev>
In-Reply-To: <405592@nixpkgs.nixlore.dev>
References: <405592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405592/commits/945d83a089897cc5aa42df4bd2d652649350f016
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
index aa1d4beea88d..08691713073c 100644
--- a/pkgs/tools/inputmethods/fcitx5/default.nix
+++ b/pkgs/tools/inputmethods/fcitx5/default.nix
@@ -15,6 +15,7 @@
   fmt,
   wayland,
   systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   wayland-protocols,
   json_c,
   isocodes,
@@ -77,7 +78,6 @@ stdenv.mkDerivation rec {
     libthai
     libdatrie
     fribidi
-    systemd
     gdk-pixbuf
     wayland
     wayland-protocols
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
     xcb-imdkit
     xkeyboard_config
     libxkbfile
-  ];
+  ] ++ lib.optional withSystemd systemd;
 
   cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     (lib.cmakeFeature "CMAKE_CROSSCOMPILING_EMULATOR" (stdenv.hostPlatform.emulator buildPackages))
@@ -103,6 +103,7 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   passthru = {
+    features = { inherit withSystemd; };
     updateScript = ./update.py;
     tests = {
       inherit (nixosTests) fcitx5;
