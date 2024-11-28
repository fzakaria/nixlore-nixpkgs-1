From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] psst: nixfmt
Date: Thu, 28 Nov 2024 09:32:22 +0000
Message-ID: <359804.patch.fba8638b6e52@nixpkgs.nixlore.dev>
In-Reply-To: <359804@nixpkgs.nixlore.dev>
References: <359804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359804/commits/fba8638b6e52f3fb3ee669566e2b7e7075228a0f
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psst/package.nix | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ps/psst/package.nix b/pkgs/by-name/ps/psst/package.nix
index 24dad343fc54..a81a8df5410d 100644
--- a/pkgs/by-name/ps/psst/package.nix
+++ b/pkgs/by-name/ps/psst/package.nix
@@ -1,4 +1,18 @@
-{ lib, fetchFromGitHub, rustPlatform, alsa-lib, atk, cairo, dbus, gdk-pixbuf, glib, gtk3, pango, pkg-config, makeDesktopItem }:
+{
+  alsa-lib,
+  atk,
+  cairo,
+  dbus,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  lib,
+  makeDesktopItem,
+  pango,
+  pkg-config,
+  rustPlatform,
+}:
 
 let
   desktopItem = makeDesktopItem {
@@ -7,7 +21,10 @@ let
     comment = "Fast and multi-platform Spotify client with native GUI";
     desktopName = "Psst";
     type = "Application";
-    categories = [ "Audio" "AudioVideo" ];
+    categories = [
+      "Audio"
+      "AudioVideo"
+    ];
     icon = "psst";
     terminal = false;
     startupWMClass = "psst-gui";
@@ -67,7 +84,10 @@ rustPlatform.buildRustPackage rec {
     description = "Fast and multi-platform Spotify client with native GUI";
     homepage = "https://github.com/jpochyla/psst";
     license = licenses.mit;
-    maintainers = with maintainers; [ vbrandl peterhoeg ];
+    maintainers = with maintainers; [
+      vbrandl
+      peterhoeg
+    ];
     mainProgram = "psst-gui";
   };
 }
