From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] valent: fix build
Date: Fri, 25 Oct 2024 01:15:05 +0000
Message-ID: <351059.patch.25e5273608f8@nixpkgs.nixlore.dev>
In-Reply-To: <351059@nixpkgs.nixlore.dev>
References: <351059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351059/commits/25e5273608f86bef60f2f8a0d87e86373057ba94
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valent/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/va/valent/package.nix b/pkgs/by-name/va/valent/package.nix
index c5f097f1dca8..b9709ac3e355 100644
--- a/pkgs/by-name/va/valent/package.nix
+++ b/pkgs/by-name/va/valent/package.nix
@@ -8,28 +8,34 @@
   pkg-config,
   wrapGAppsHook4,
   evolution-data-server-gtk4,
+  libsysprof-capture,
   glib,
   glib-networking,
   gnutls,
+  appstream,
   gst_all_1,
   json-glib,
   libadwaita,
   libpeas2,
   libportal-gtk4,
   pipewire,
+  libphonenumber,
+  libportal,
   pulseaudio,
+  vala,
+  tracker,
   sqlite,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valent";
-  version = "1.0.0.alpha.45";
+  version = "1.0.0.alpha.46-unstable-2024-10-05";
 
   src = fetchFromGitHub {
     owner = "andyholmes";
     repo = "valent";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-hOVWvk4U6VoWAvXNHK1vTm/am69EFqDmSb0NofWVQj8=";
+    rev = "e870cbfd5a1f15e6ac8550500aefe8ea6d2c4539";
+    hash = "sha256-qr9wfgt7+mcmni9JrxZAui069cfvyAo38isMbciM1aQ=";
     fetchSubmodules = true;
   };
 
@@ -39,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     wrapGAppsHook4
+    appstream # appstreamcli
+    vala # vapigen
   ];
 
   buildInputs = [
@@ -51,16 +59,19 @@ stdenv.mkDerivation (finalAttrs: {
     json-glib
     libadwaita
     libpeas2
+    libportal
+    libphonenumber
     libportal-gtk4
+    tracker
     pipewire
     pulseaudio
+    libsysprof-capture
     sqlite
-  ];
+  ]; # optional dependency libwalbottle-0
 
   mesonFlags = [
     "-Dplugin_bluez=true"
-    # FIXME: libpeas2 (and libpeas) not compiled with -Dvapi=true
-#    "-Dvapi=false"
+    "-Dvapi=true"
   ];
 
   meta = {
