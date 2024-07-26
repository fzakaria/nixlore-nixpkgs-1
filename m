From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pantheon.elementary-music: 7.1.0 -> 8.0.0
Date: Fri, 26 Jul 2024 13:47:49 +0000
Message-ID: <330174.patch.2980f5d17eaa@nixpkgs.nixlore.dev>
In-Reply-To: <330174@nixpkgs.nixlore.dev>
References: <330174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330174/commits/2980f5d17eaaf93fe2ba0e7ffca664acbcb352c1
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/music/compare/7.1.0...8.0.0
---
 .../pantheon/apps/elementary-music/default.nix      | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-music/default.nix b/pkgs/desktops/pantheon/apps/elementary-music/default.nix
index 258ff8e2dadb..49cc2c2e42bc 100644
--- a/pkgs/desktops/pantheon/apps/elementary-music/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-music/default.nix
@@ -5,7 +5,6 @@
 , meson
 , ninja
 , pkg-config
-, python3
 , vala
 , wrapGAppsHook4
 , elementary-gtk-theme
@@ -14,24 +13,24 @@
 , granite7
 , gst_all_1
 , gtk4
+, libadwaita
 }:
 
 stdenv.mkDerivation rec {
   pname = "elementary-music";
-  version = "7.1.0";
+  version = "8.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "music";
     rev = version;
-    sha256 = "sha256-L+E5gDtIgVkfmOIhzS7x8vtyMJYqx/UQpYMChrt2Tgo=";
+    sha256 = "sha256-pqOAeHTFWSoJqXE9UCUkVIy5T7EoYsieJ4PMU1oX9ko=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
-    python3
     vala
     wrapGAppsHook4
   ];
@@ -41,6 +40,7 @@ stdenv.mkDerivation rec {
     glib
     granite7
     gtk4
+    libadwaita
   ] ++ (with gst_all_1; [
     gst-plugins-bad
     gst-plugins-base
@@ -49,11 +49,6 @@ stdenv.mkDerivation rec {
     gstreamer
   ]);
 
-  postPatch = ''
-    chmod +x meson/post_install.py
-    patchShebangs meson/post_install.py
-  '';
-
   preFixup = ''
     gappsWrapperArgs+=(
       # The GTK theme is hardcoded.
