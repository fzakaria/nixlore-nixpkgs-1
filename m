From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pantheon.wingpanel-quick-settings: 1.0.1 -> 1.1.0
Date: Thu, 06 Mar 2025 15:49:29 +0000
Message-ID: <387627.patch.cddfe271e8ca@nixpkgs.nixlore.dev>
In-Reply-To: <387627@nixpkgs.nixlore.dev>
References: <387627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387627/commits/cddfe271e8ca2f53a857339ae24a9f2560637840
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/quick-settings/compare/1.0.1...1.1.0
---
 .../quick-settings/default.nix                 | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/quick-settings/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/quick-settings/default.nix
index 1d895f11887b..13c589fcfe3a 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/quick-settings/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/quick-settings/default.nix
@@ -2,12 +2,15 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   nix-update-script,
   glib,
   meson,
   ninja,
   pkg-config,
   vala,
+  wayland-scanner,
+  accountsservice,
   elementary-settings-daemon,
   granite,
   gtk3,
@@ -16,21 +19,29 @@
   libportal,
   packagekit,
   wayland,
-  wayland-scanner,
   wingpanel,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wingpanel-quick-settings";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "quick-settings";
     rev = finalAttrs.version;
-    hash = "sha256-I5RCMd3lkWOkpoawCXYuGHDa49A+wVlIlM8U2hRfq/o=";
+    hash = "sha256-77NkzdE0Z655qeh718L4Mil6FkMxTNaEqh7DLHoldQ4=";
   };
 
+  patches = [
+    # Adapt to uid_t being an available type since Vala 0.56.17
+    # https://github.com/elementary/quick-settings/pull/91
+    (fetchpatch {
+      url = "https://github.com/elementary/quick-settings/commit/765a77ded353e4eedfe62a2116e252cc107cef5a.patch";
+      hash = "sha256-Q9+eLwjsHktEdVRh7LmmJKK5RcizI+lIiIgICZcILQY=";
+    })
+  ];
+
   nativeBuildInputs = [
     glib # glib-compile-resources
     meson
@@ -41,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    accountsservice
     elementary-settings-daemon # for prefers-color-scheme
     glib
     granite
