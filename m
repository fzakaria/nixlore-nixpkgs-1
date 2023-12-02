From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] transmission_4-gtk: include default icon theme on darwin
Date: Sat, 02 Dec 2023 12:23:47 +0000
Message-ID: <271650.patch.c2bddce3634f@nixpkgs.nixlore.dev>
In-Reply-To: <271650@nixpkgs.nixlore.dev>
References: <271650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271650/commits/c2bddce3634f9263be890167bce156e4e28508fd
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/transmission/4.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 2466a59fe58f..d85fc8c7587c 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -28,6 +28,7 @@
 , enableGTK3 ? false
 , gtkmm3
 , xorg
+, gnome
 , wrapGAppsHook
 , enableQt ? false
 , qt5
@@ -117,6 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableQt [ qt5.qttools qt5.qtbase ]
   ++ lib.optionals enableGTK3 [ gtkmm3 xorg.libpthreadstubs ]
+  ++ lib.optionals (stdenv.isDarwin && enableGTK3) [ gnome.adwaita-icon-theme ]
   ++ lib.optionals enableSystemd [ systemd ]
   ++ lib.optionals stdenv.isLinux [ inotify-tools ]
   ++ lib.optionals stdenv.isDarwin [ libiconv Foundation ];
@@ -156,6 +158,12 @@ stdenv.mkDerivation (finalAttrs: {
     write-darwin-bundle "$out" "Transmission" "${finalAttrs.meta.mainProgram}" "AppIcon"
   '';
 
+  preFixup = lib.optionalString (stdenv.isDarwin && enableGTK3) ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS"
+    )
+  '';
+
   passthru.tests = {
     apparmor = nixosTests.transmission_4; # starts the service with apparmor enabled
     smoke-test = nixosTests.bittorrent;
