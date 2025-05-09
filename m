From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: add withSystemd option
Date: Fri, 09 May 2025 14:01:46 +0000
Message-ID: <405589.patch.9840f59f17e4@nixpkgs.nixlore.dev>
In-Reply-To: <405589@nixpkgs.nixlore.dev>
References: <405589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405589/commits/9840f59f17e44b51277077c96f1d005260c057d3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freerdp/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 91b50105ce87..2b4fbca85de4 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -46,6 +46,7 @@
   SDL2_ttf,
   SDL2_image,
   systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   libjpeg_turbo,
   libkrb5,
   libopus,
@@ -145,10 +146,12 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       alsa-lib
       fuse3
-      systemd
       wayland
       wayland-scanner
     ]
+    ++ lib.optionals withSystemd [
+      systemd
+    ]
     ++ lib.optionals withUnfree [
       faac
     ];
@@ -194,6 +197,7 @@ stdenv.mkDerivation (finalAttrs: {
   );
 
   passthru.tests = {
+    features = { inherit withSystemd withUnfree; };
     inherit remmina;
     inherit gnome-remote-desktop;
   };
