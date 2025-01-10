From: "Abdallah" <33910565+body20002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xdg-desktop-portal-termfilechooser: changed source package
Date: Fri, 10 Jan 2025 01:15:15 +0000
Message-ID: <372528.patch.dc57667f6a65@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528/commits/dc57667f6a6565efc619b771aa35c63e481df5ba
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                                | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
index 8e31c8ed25e8..aa66fe382ca5 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
@@ -9,20 +9,15 @@
   inih,
   systemd,
   scdoc,
-  pipewire,
-  wayland,
-  wayland-protocols,
-  libgbm,
-  wayland-scanner,
 }:
 stdenv.mkDerivation {
   pname = "xdg-desktop-portal-termfilechooser";
   version = "0.4.0";
 
   src = fetchgit {
-    url = "https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser.git";
-    rev = "a0b20c06e3d45cf57218c03fce1111671a617312";
-    hash = "sha256-MOS2dS2PeH5O0FKxZfcJUAmCViOngXHZCyjRmwAqzqE=";
+    url = "https://github.com/hunkyburrito/xdg-desktop-portal-termfilechooser";
+    rev = "c35af27e323a492cbb3b19bdd135657ae523caef";
+    hash = "sha256-9bxhKkk5YFBhR2ylcDzlvt4ltYuF174w00EJK5r3aY0=";
   };
 
   nativeBuildInputs = [
@@ -30,24 +25,19 @@ stdenv.mkDerivation {
     ninja
     pkg-config
     scdoc
-    wayland-scanner
   ];
 
   buildInputs = [
     xdg-desktop-portal
     inih
     systemd
-    pipewire
-    wayland
-    wayland-protocols
-    libgbm
   ];
 
   mesonFlags = [ "-Dsd-bus-provider=libsystemd" ];
 
   meta = with lib; {
     description = "xdg-desktop-portal backend for choosing files with your favorite file chooser";
-    homepage = "https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser";
+    homepage = "https://github.com/hunkyburrito/xdg-desktop-portal-termfilechooser";
     license = licenses.mit;
     platforms = platforms.linux;
     maintainers = with lib.maintainers; [ body20002 ];
