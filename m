From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] modrinth-app: support all openal backends on linux
Date: Thu, 22 Aug 2024 08:18:58 +0000
Message-ID: <336494.patch.6fa0069c64cb@nixpkgs.nixlore.dev>
In-Reply-To: <336494@nixpkgs.nixlore.dev>
References: <336494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336494/commits/6fa0069c64cb4df6442e00f5548cd6d1b2f8669e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modrinth-app/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index c5e236f7e6a3..8f17cd3c9e7c 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -4,6 +4,7 @@
   symlinkJoin,
   modrinth-app-unwrapped,
   addDriverRunpath,
+  alsa-lib,
   flite,
   glib-networking,
   jdk8,
@@ -15,7 +16,9 @@
     jdk21
   ],
   libGL,
+  libjack2,
   libpulseaudio,
+  pipewire,
   udev,
   wrapGAppsHook3,
   xorg,
@@ -51,7 +54,10 @@ symlinkJoin rec {
       flite
 
       # openal
+      alsa-lib
+      libjack2
       libpulseaudio
+      pipewire
 
       # oshi
       udev
