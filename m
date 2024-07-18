From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonDS: Add qtwayland for Qt wayland plugin
Date: Thu, 18 Jul 2024 13:14:52 +0000
Message-ID: <328173.patch.2ab27f2619e0@nixpkgs.nixlore.dev>
In-Reply-To: <328173@nixpkgs.nixlore.dev>
References: <328173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328173/commits/2ab27f2619e04ea987b3312bc369cebcf68d3524
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it fails to start on Wayland:

qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
---
 pkgs/by-name/me/melonDS/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index c86eb061c267..ff1b20f151d1 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -20,6 +20,7 @@ let
   inherit (qt6)
     qtbase
     qtmultimedia
+    qtwayland
     wrapQtAppsHook;
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -50,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
   ] ++ lib.optionals stdenv.isLinux [
     wayland
+    qtwayland
   ];
 
   cmakeFlags = [
