From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.gsconnect: patch also gsconnect-preferences executable script
Date: Tue, 17 Dec 2024 10:23:08 +0000
Message-ID: <365869.patch.7ebf49648242@nixpkgs.nixlore.dev>
In-Reply-To: <365869@nixpkgs.nixlore.dev>
References: <365869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365869/commits/7ebf496482426477639d1cfea1447d3821363a83
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #363724
---
 .../gnome/extensions/gsconnect/fix-paths.patch      | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch b/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch
index 7fe5e33fa6ad..2ab8f86cf672 100644
--- a/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch
+++ b/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch
@@ -32,6 +32,19 @@ index 53ecd5fc..78782357 100644
  import Gio from 'gi://Gio';
  import GObject from 'gi://GObject';
  
+diff --git i/src/gsconnect-preferences w/src/gsconnect-preferences
+index b16ddc7d..263dfb04 100755
+--- a/src/gsconnect-preferences
++++ b/src/gsconnect-preferences
+@@ -6,6 +6,8 @@
+ 
+ // -*- mode: js; -*-
+ 
++import './__nix-prepend-search-paths.js';
++
+ import Gdk from 'gi://Gdk?version=3.0';
+ import 'gi://GdkPixbuf?version=2.0';
+ import Gio from 'gi://Gio?version=2.0';
 diff --git a/src/prefs.js b/src/prefs.js
 index dd20fd20..5f82c53a 100644
 --- a/src/prefs.js
