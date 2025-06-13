From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pantheon.wingpanel-quick-settings: 1.1.0 -> 1.2.0
Date: Fri, 13 Jun 2025 15:18:45 +0000
Message-ID: <416478.patch.f345c24ceac3@nixpkgs.nixlore.dev>
In-Reply-To: <416478@nixpkgs.nixlore.dev>
References: <416478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416478/commits/f345c24ceac3eb486685aa9e1098dbc7a749318d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/quick-settings/compare/1.1.0...1.2.0
---
 .../quick-settings/default.nix                     | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/quick-settings/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/quick-settings/default.nix
index 62fdb94d9369..6a5b7e805bda 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/quick-settings/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/quick-settings/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   nix-update-script,
   glib,
   meson,
@@ -24,24 +23,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wingpanel-quick-settings";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "quick-settings";
     rev = finalAttrs.version;
-    hash = "sha256-77NkzdE0Z655qeh718L4Mil6FkMxTNaEqh7DLHoldQ4=";
+    hash = "sha256-G8nwEbMMHVaT7czDG1E/AMsMdSYtmh0oiMruGr2tMdg=";
   };
 
-  patches = [
-    # Adapt to uid_t being an available type since Vala 0.56.17
-    # https://github.com/elementary/quick-settings/pull/91
-    (fetchpatch {
-      url = "https://github.com/elementary/quick-settings/commit/765a77ded353e4eedfe62a2116e252cc107cef5a.patch";
-      hash = "sha256-Q9+eLwjsHktEdVRh7LmmJKK5RcizI+lIiIgICZcILQY=";
-    })
-  ];
-
   nativeBuildInputs = [
     glib # glib-compile-resources
     meson
