From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-remote-desktop: Allow enabling VNC support
Date: Wed, 07 Feb 2024 02:26:51 +0000
Message-ID: <286867.patch.7a5762e4a034@nixpkgs.nixlore.dev>
In-Reply-To: <286867@nixpkgs.nixlore.dev>
References: <286867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286867/commits/7a5762e4a0340f5946bf7eab6485705749846f29
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
index 9b2f0876d7f5..ef3a6ec2e68d 100644
--- a/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
@@ -23,6 +23,9 @@
 , tpm2-tss
 , fuse3
 , gnome
+, libvncserver
+, # Not recommended by upstream: https://github.com/GNOME/gnome-remote-desktop/commit/55ce55afa1ddb502d4c8e13ae813f348d5f76402
+  enableVnc ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -60,12 +63,12 @@ stdenv.mkDerivation rec {
     libxkbcommon
     pipewire
     systemd
-  ];
+  ] ++ lib.optional enableVnc libvncserver;
 
   mesonFlags = [
     "-Dsystemd_user_unit_dir=${placeholder "out"}/lib/systemd/user"
     "-Dtests=false" # Too deep of a rabbit hole.
-  ];
+  ] ++ lib.optional enableVnc "-Dvnc=true";
 
   passthru = {
     updateScript = gnome.updateScript {
