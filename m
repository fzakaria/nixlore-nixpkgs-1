From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] spacedrive: Use libsoup 3.0
Date: Mon, 02 Dec 2024 00:00:00 +0000
Message-ID: <360908.patch.c2243585486f@nixpkgs.nixlore.dev>
In-Reply-To: <360908@nixpkgs.nixlore.dev>
References: <360908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360908/commits/c2243585486fe159c5f291468727bc4c3828fea2
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WebKitGTK 4.1 ABI requires libsoup 3.0. It probably only worked because `webkitgtk_4_1` propagates `libsoup_3` and we were lucky that that version got picked up.
---
 pkgs/by-name/sp/spacedrive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
index db17baa6534b..fb1e74801f9c 100644
--- a/pkgs/by-name/sp/spacedrive/package.nix
+++ b/pkgs/by-name/sp/spacedrive/package.nix
@@ -10,7 +10,7 @@
   gdk-pixbuf,
   glib,
   gst_all_1,
-  libsoup,
+  libsoup_3,
   webkitgtk_4_1,
   xdotool,
 }:
@@ -106,7 +106,7 @@ else
     buildInputs = [
       xdotool
       glib
-      libsoup
+      libsoup_3
       webkitgtk_4_1
       gdk-pixbuf
       gst_all_1.gst-plugins-ugly
