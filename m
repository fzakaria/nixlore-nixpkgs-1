From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pavucontrol: 5.0 -> 6.0
Date: Mon, 29 Jul 2024 14:40:19 +0000
Message-ID: <330873.patch.56956e39dde7@nixpkgs.nixlore.dev>
In-Reply-To: <330873@nixpkgs.nixlore.dev>
References: <330873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330873/commits/56956e39dde7233422c8e0a47800820ce6c726bf
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/pulseaudio/pavucontrol/-/compare/v5.0...v6.0
---
 .../audio/pavucontrol/default.nix             | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/pavucontrol/default.nix b/pkgs/applications/audio/pavucontrol/default.nix
index f6830469f6c7..dca90a8f5fd0 100644
--- a/pkgs/applications/audio/pavucontrol/default.nix
+++ b/pkgs/applications/audio/pavucontrol/default.nix
@@ -5,39 +5,50 @@
   pkg-config,
   intltool,
   libpulseaudio,
-  gtkmm3,
+  gtkmm4,
   libsigcxx,
+  # Since version 6.0, libcanberra is optional
+  withLibcanberra ? true,
   libcanberra-gtk3,
   json-glib,
   adwaita-icon-theme,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
+  meson,
+  ninja,
+  libpressureaudio,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pavucontrol";
-  version = "5.0";
+  version = "6.0";
 
   src = fetchurl {
     url = "https://freedesktop.org/software/pulseaudio/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-zityw7XxpwrQ3xndgXUPlFW9IIcNHTo20gU2ry6PTno=";
+    sha256 = "sha256-hchg1o/x+CzZjHKpJXGEvuOSmVeKsSLSm8Uey+z79ls=";
   };
 
   buildInputs = [
     libpulseaudio
-    gtkmm3
+    gtkmm4
     libsigcxx
-    libcanberra-gtk3
+    (lib.optionals withLibcanberra libcanberra-gtk3)
     json-glib
     adwaita-icon-theme
+    libpressureaudio
   ];
 
   nativeBuildInputs = [
     pkg-config
     intltool
-    wrapGAppsHook3
+    wrapGAppsHook4
+    meson
+    ninja
   ];
 
-  configureFlags = [ "--disable-lynx" ];
+  mesonFlags = [
+    "--prefix=${placeholder "out"}"
+    (lib.mesonBool "lynx" false)
+  ];
 
   enableParallelBuilding = true;
 
