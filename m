From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lite-xl: 2.1.7 -> 2.1.8
Date: Mon, 09 Jun 2025 19:43:00 +0000
Message-ID: <415395.patch.ea87e5d0465d@nixpkgs.nixlore.dev>
In-Reply-To: <415395@nixpkgs.nixlore.dev>
References: <415395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415395/commits/ea87e5d0465d286e07600d76fefa1bc8cf249549
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lite-xl/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lite-xl/package.nix b/pkgs/by-name/li/lite-xl/package.nix
index 44c478e7209e..802f5105627d 100644
--- a/pkgs/by-name/li/lite-xl/package.nix
+++ b/pkgs/by-name/li/lite-xl/package.nix
@@ -5,27 +5,30 @@
   lua5_4,
   meson,
   ninja,
+  cmake,
   pcre2,
   pkg-config,
   SDL2,
+  sdl3,
   stdenv,
 }:
 
 stdenv.mkDerivation rec {
   pname = "lite-xl";
-  version = "2.1.7";
+  version = "2.1.8";
 
   src = fetchFromGitHub {
     owner = "lite-xl";
     repo = "lite-xl";
     rev = "v${version}";
-    hash = "sha256-Ig0XDxnll/zruAwWHwuXiqumBXgAPxuK0E1ELupvcXo=";
+    hash = "sha256-9JpD7f5vOGhLW8dBjjYUI5PSaz/XWW5sIOZCAbKhxtE=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
+    cmake
   ];
 
   buildInputs = [
@@ -33,6 +36,7 @@ stdenv.mkDerivation rec {
     lua5_4
     pcre2
     SDL2
+    sdl3
   ];
 
   mesonFlags = [
