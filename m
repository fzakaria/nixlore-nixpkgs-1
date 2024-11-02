From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hypridle: systemd -> systemdLibs
Date: Sat, 02 Nov 2024 15:42:25 +0000
Message-ID: <353153.patch.619980e7caee@nixpkgs.nixlore.dev>
In-Reply-To: <353153@nixpkgs.nixlore.dev>
References: <353153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353153/commits/619980e7caee2c3ba0f28db78e8914509c24290b
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only need `libsystemd`, so no need to import the whole `systemd` package. This can reduce the size.
---
 pkgs/by-name/hy/hypridle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hypridle/package.nix b/pkgs/by-name/hy/hypridle/package.nix
index 370b99283a4c..6265bd2dc005 100644
--- a/pkgs/by-name/hy/hypridle/package.nix
+++ b/pkgs/by-name/hy/hypridle/package.nix
@@ -10,7 +10,7 @@
   wayland-scanner,
   hyprlang,
   sdbus-cpp_2,
-  systemd,
+  systemdLibs,
   nix-update-script,
 }:
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     hyprlang
     hyprutils
     sdbus-cpp_2
-    systemd
+    systemdLibs
     wayland
     wayland-protocols
   ];
