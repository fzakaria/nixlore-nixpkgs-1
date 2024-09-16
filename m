From: "Tracy Wadleigh" <tracy.wadleigh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable cdio_paranoia in mpd.
Date: Mon, 16 Sep 2024 17:28:28 +0000
Message-ID: <342358.patch.c2933f4ca4a2@nixpkgs.nixlore.dev>
In-Reply-To: <342358@nixpkgs.nixlore.dev>
References: <342358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342358/commits/c2933f4ca4a2b7e1e1a9976d3227ef52a4bc57d4
X-GitHub-Login: twadleigh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 57178da7297f..829df9c427ba 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -2,7 +2,7 @@
 # Darwin inputs
 , AudioToolbox, AudioUnit
 # Inputs
-, curl, libmms, libnfs, liburing, samba
+, curl, libcdio, libcdio-paranoia, libmms, libnfs, liburing, samba
 # Archive support
 , bzip2, zziplib
 # Codecs
@@ -37,6 +37,7 @@ let
     udisks        = [ dbus ];
     webdav        = [ curl expat ];
     # Input plugins
+    cdio_paranoia = [ libcdio libcdio-paranoia ];
     curl          = [ curl ];
     io_uring      = [ liburing ];
     mms           = [ libmms ];
