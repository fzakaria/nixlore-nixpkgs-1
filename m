From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux: 2.6.6-unstable-2024-06-09 -> 2.6.6-unstable-2025-01-20
Date: Sat, 12 Apr 2025 20:27:12 +0000
Message-ID: <398207.patch.6d54045c1bbd@nixpkgs.nixlore.dev>
In-Reply-To: <398207@nixpkgs.nixlore.dev>
References: <398207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398207/commits/6d54045c1bbdcabda3f89fd94fb95a4421df2b23
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fceux/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 7f01638b96c5..8b9d74774649 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   SDL2,
   cmake,
   fetchFromGitHub,
@@ -12,7 +13,6 @@
   pkg-config,
   qt5,
   qt6,
-  stdenv,
   x264,
   # Configurable options
   ___qtVersion ? "5",
@@ -31,13 +31,13 @@ assert lib.elem ___qtVersion [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "fceux";
-  version = "2.6.6-unstable-2024-06-09";
+  version = "2.6.6-unstable-2025-01-20";
 
   src = fetchFromGitHub {
     owner = "TASEmulators";
     repo = "fceux";
-    rev = "f980ec2bc7dc962f6cd76b9ae3131f2eb902c9e7";
-    hash = "sha256-baAjrTzRp61Lw1p5axKJ97PuFiuBNQewXrlN0s8o7us=";
+    rev = "2b8f6e76271341616920bb7e0c54ee48570783d3";
+    hash = "sha256-2QDiAk2HO9oQ1gNvc7QFZSCbWkCDYW5OJWT8f4bmXyg=";
   };
 
   nativeBuildInputs = [
@@ -60,15 +60,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  postInstall = ''
+    substituteInPlace $out/share/applications/fceux.desktop \
+      --replace-fail "/usr/bin/" "" \
+      --replace-fail "/usr/share/pixmaps/" ""
+  '';
+
   meta = {
-    homepage = "http://www.fceux.com/";
+    homepage = "http://www.fceux.com";
     description = "Nintendo Entertainment System (NES) Emulator";
-    changelog = "https://github.com/TASEmulators/blob/fceux/${finalAttrs.src.rev}/changelog.txt";
+    changelog = "https://github.com/TASEmulators/fceux/blob/${finalAttrs.src.rev}/changelog.txt";
     license = with lib.licenses; [ gpl2Plus ];
     mainProgram = "fceux";
-    maintainers = with lib.maintainers; [
-      sbruder
-    ];
+    maintainers = with lib.maintainers; [ sbruder ];
     platforms = lib.platforms.linux;
   };
 })
