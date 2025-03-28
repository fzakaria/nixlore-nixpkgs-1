From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libevdev: 1.13.3 -> 1.13.4
Date: Fri, 28 Mar 2025 22:51:57 +0000
Message-ID: <394133.patch.7eb5686bf911@nixpkgs.nixlore.dev>
In-Reply-To: <394133@nixpkgs.nixlore.dev>
References: <394133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394133/commits/7eb5686bf911f86b935b6edf4aa7b9deff5c53a6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/libevdev/libevdev/-/compare/libevdev-1.13.3...libevdev-1.13.4?from_project_id=167&straight=false
---
 pkgs/by-name/li/libevdev/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libevdev/package.nix b/pkgs/by-name/li/libevdev/package.nix
index 5d56ee62fe64..dab1e65b1508 100644
--- a/pkgs/by-name/li/libevdev/package.nix
+++ b/pkgs/by-name/li/libevdev/package.nix
@@ -2,19 +2,23 @@
   lib,
   stdenv,
   fetchurl,
+  pkg-config,
   python3,
 }:
 
 stdenv.mkDerivation rec {
   pname = "libevdev";
-  version = "1.13.3";
+  version = "1.13.4";
 
   src = fetchurl {
     url = "https://www.freedesktop.org/software/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-q/GqzoYgjuvdXTVQ/97UyNc7tAW3ltUcOJydBgTLz78=";
+    hash = "sha256-8Aq41CrYuQUpb6tn4TuHHxpCSDkzFRZkIQD4KtiBJ80=";
   };
 
-  nativeBuildInputs = [ python3 ];
+  nativeBuildInputs = [
+    pkg-config
+    python3
+  ];
 
   meta = with lib; {
     description = "Wrapper library for evdev devices";
