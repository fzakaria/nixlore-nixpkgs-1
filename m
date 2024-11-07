From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budgie-media-player-applet: 1.0.1 -> 1.1.1
Date: Thu, 07 Nov 2024 19:56:35 +0000
Message-ID: <354308.patch.dd59f2cfe919@nixpkgs.nixlore.dev>
In-Reply-To: <354308@nixpkgs.nixlore.dev>
References: <354308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354308/commits/dd59f2cfe9199a7314b3ed4221ff50acd7027780
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bu/budgie-media-player-applet/package.nix      | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-media-player-applet/package.nix b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
index ee883480d3cb..7d7065dcef81 100644
--- a/pkgs/by-name/bu/budgie-media-player-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   glib,
+  gtk3,
   meson,
   ninja,
   nix-update-script,
@@ -11,30 +12,31 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-media-player-applet";
-  version = "1.0.1";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "zalesyc";
     repo = "budgie-media-player-applet";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-E4aD7/SJNvWe6B3iX8fUZeZj14+uxjn0s+30BhU0dxE=";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-wmtO4Djs1xXBjimAEV6pvPo7zxDM+XQIOi/WOPRieQ8=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
-    glib # glib-compile-schemas
+    glib # for `glib-compile-schemas`
+    gtk3 # for `gtk-update-icon-theme`
     meson
     ninja
     python3Packages.wrapPython
   ];
 
   pythonPath = with python3Packages; [
-    pillow
     requests
   ];
 
   postPatch = ''
     substituteInPlace meson.build --replace-fail "/usr" "$out"
-    substituteInPlace meson_post_install.py --replace-fail '"/", "usr"' "\"$out\""
   '';
 
   postFixup = ''
