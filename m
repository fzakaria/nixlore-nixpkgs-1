From: "nani8ot" <github@wiedemer.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-mpv-shim: fix discord rich presence by adding dependencie
Date: Tue, 13 May 2025 22:13:39 +0000
Message-ID: <406879.patch.d28c7f6a01bb@nixpkgs.nixlore.dev>
In-Reply-To: <406879@nixpkgs.nixlore.dev>
References: <406879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406879/commits/d28c7f6a01bb3ff75238a8f8272047d3d30a6ea5
X-GitHub-Login: nani8ot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pypresence is required for jellyfin-mpv-shim's Discord Rich Presence to work.
---
 pkgs/applications/video/jellyfin-mpv-shim/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
index 5fe8e8be2f25..4b70074b29f0 100644
--- a/pkgs/applications/video/jellyfin-mpv-shim/default.nix
+++ b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
@@ -15,6 +15,7 @@
   pywebview,
   tkinter,
   wrapGAppsHook3,
+  pypresence,
 }:
 
 buildPythonApplication rec {
@@ -45,6 +46,9 @@ buildPythonApplication rec {
     # display_mirror dependencies
     jinja2
     pywebview
+    
+    # discord rich presence dependencie
+    pypresence
   ];
 
   # override $HOME directory:
