From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-upower-notify: 0-unstable-2019-01-06 -> 0-unstable-2024-07-20
Date: Sun, 21 Jul 2024 08:40:46 +0000
Message-ID: <328863.patch.390fccd1e853@nixpkgs.nixlore.dev>
In-Reply-To: <328863@nixpkgs.nixlore.dev>
References: <328863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328863/commits/390fccd1e8532460ed37ecc03fa6ebb1ddfe1c50
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/tools/misc/upower-notify/default.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/upower-notify/default.nix b/pkgs/tools/misc/upower-notify/default.nix
index 205735ae0138..83ef9e95fb67 100644
--- a/pkgs/tools/misc/upower-notify/default.nix
+++ b/pkgs/tools/misc/upower-notify/default.nix
@@ -1,4 +1,8 @@
-{ lib, buildGoModule, fetchFromGitHub, fetchpatch }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
 
 # To use upower-notify, the maintainer suggests adding something like this to your configuration.nix:
 #
@@ -8,23 +12,15 @@
 # '';
 buildGoModule {
   pname = "upower-notify";
-  version = "0-unstable-2019-01-06";
+  version = "0-unstable-2024-07-20";
 
   src = fetchFromGitHub {
     owner = "omeid";
     repo = "upower-notify";
-    rev = "7013b0d4d2687e03554b1287e566dc8979896ea5";
-    sha256 = "sha256-8kGMeWIyM6ML1ffQ6L+SNzuBb7e5Y5I5QKMkyEjSVEA=";
+    rev = "c05ffbba9b8d475573be0908d75ac7c64d74be2d";
+    sha256 = "sha256-y+Cy3jkIfWiqF2HFopafdNSyGVA2ws4250Lg02rVxmo=";
   };
 
-  patches = [
-    # Migrate to Go module
-    (fetchpatch {
-      url = "https://github.com/omeid/upower-notify/commit/dff8ad7e33e5b0cf148e73c6ea0c358da72006ed.patch";
-      hash = "sha256-zPSryo6f+6QGgjOkC3W1fPIbZ3FD6S/rAuBJXHWqjZg=";
-    })
-  ];
-
   vendorHash = "sha256-58zK6t3rb+19ilaQaNgsMVFQBYKPIV40ww8klrGbpnw=";
   proxyVendor = true;
 
