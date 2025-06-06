From: "Jie Zhu" <alienchuj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lan-mouse: install desktop and icon file
Date: Fri, 06 Jun 2025 04:36:36 +0000
Message-ID: <414420.patch.8544d73e93bd@nixpkgs.nixlore.dev>
In-Reply-To: <414420@nixpkgs.nixlore.dev>
References: <414420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414420/commits/8544d73e93bd2b783a20ebd490e448cd6cff59f7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e340fef5de52b7302abccc1e3be99d144c64ff8b)
---
 pkgs/by-name/la/lan-mouse/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
index a32cc9cc4956..529c4f98dbf0 100644
--- a/pkgs/by-name/la/lan-mouse/package.nix
+++ b/pkgs/by-name/la/lan-mouse/package.nix
@@ -50,6 +50,11 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-+UXRBYfbkb114mwDGj36oG5ZT3TQtcEzsbyZvtWTMxM=";
 
+  postInstall = ''
+    install -Dm444 de.feschber.LanMouse.desktop -t $out/share/applications
+    install -Dm444 lan-mouse-gtk/resources/de.feschber.LanMouse.svg -t $out/share/icons/hicolor/scalable/apps
+  '';
+
   meta = {
     description = "Software KVM switch for sharing a mouse and keyboard with multiple hosts through the network";
     homepage = "https://github.com/feschber/lan-mouse";
