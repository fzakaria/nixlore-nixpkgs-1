From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spotify-tray: 1.3.2 -> 1.3.2-unstable-2024-02-10
Date: Sat, 02 Mar 2024 01:21:54 +0000
Message-ID: <292692.patch.6e2ec958ec8d@nixpkgs.nixlore.dev>
In-Reply-To: <292692@nixpkgs.nixlore.dev>
References: <292692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292692/commits/6e2ec958ec8d598ef1454711d9b4a8c8787b0b1c
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-tray/package.nix | 30 ++++++++++--------------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-tray/package.nix b/pkgs/by-name/sp/spotify-tray/package.nix
index 372e468487fd..f5fb7e2c2c33 100644
--- a/pkgs/by-name/sp/spotify-tray/package.nix
+++ b/pkgs/by-name/sp/spotify-tray/package.nix
@@ -1,34 +1,28 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, pkg-config, gtk3 }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, gtk3 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "spotify-tray";
-  version = "1.3.2";
+  version = "1.3.2-unstable-2024-02-10";
 
   src = fetchFromGitHub {
     owner = "tsmetana";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-E86rA8cBjy/bI7sZHlT40o7i23PcONXT5GTHEfcaDf0=";
+    repo = "spotify-tray";
+    rev = "faf3a72a695c5271361af13f44a65ac3ee481697";
+    hash = "sha256-OX8RUmJedPMJFOGhnfOKkHDU9P34XCQCvzd/MPwi52M=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-building-with-automake-1.16.5.patch";
-      url = "https://github.com/tsmetana/spotify-tray/commit/1305f473ba4a406e907b98c8255f23154f349613.patch";
-      sha256 = "sha256-u2IopfMzNCu2F06RZoJw3OAsRxxZYdIMnKnyb7/KBgk=";
-    })
-  ];
-
   nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   buildInputs = [ gtk3 ];
 
-  meta = with lib; {
+  strictDeps = true;
+
+  meta = {
     homepage = "https://github.com/tsmetana/spotify-tray";
     description = "Adds a tray icon to the Spotify Linux client application.";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ Enzime ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ Enzime ];
     mainProgram = "spotify-tray";
   };
 }
