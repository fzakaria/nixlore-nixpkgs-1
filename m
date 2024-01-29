From: "Nianqing Yao" <imbearchild@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-viewer: add GStreamer in buildInputs
Date: Mon, 29 Jan 2024 02:46:59 +0000
Message-ID: <284662.patch.50acbada81e3@nixpkgs.nixlore.dev>
In-Reply-To: <284662@nixpkgs.nixlore.dev>
References: <284662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284662/commits/50acbada81e3b47cd495bee38884c5bf453c71c8
X-GitHub-Login: ImBearChild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables audio playback from virtual machines on the host system.
Fix #284447.
---
 pkgs/applications/virtualization/virt-viewer/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/virt-viewer/default.nix b/pkgs/applications/virtualization/virt-viewer/default.nix
index 58d9edb269a4..1aca58af5c77 100644
--- a/pkgs/applications/virtualization/virt-viewer/default.nix
+++ b/pkgs/applications/virtualization/virt-viewer/default.nix
@@ -5,6 +5,7 @@
 , fetchpatch
 , gdbm
 , glib
+, gst_all_1
 , gsettings-desktop-schemas
 , gtk-vnc
 , gtk3
@@ -64,6 +65,8 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
     bash-completion
     glib
     gsettings-desktop-schemas
