From: =?utf-8?q?Paw_M=C3=B8ller?= <pawsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] urh: add wrapGAppsHook3
Date: Tue, 19 Nov 2024 21:37:07 +0000
Message-ID: <357400.patch.3e11c9af0dd7@nixpkgs.nixlore.dev>
In-Reply-To: <357400@nixpkgs.nixlore.dev>
References: <357400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357400/commits/3e11c9af0dd7a0e914a7ef2ac887aaec21c78d05
X-GitHub-Login: pawsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the GSettings errors
 GLib-GIO-ERROR **: No GSettings schemas are installed on the system (openscad:26805): GLib-GIO-ERROR **: 13:10:37.913: Settings schema 'org.gtk.Settings.FileChooser' is not installed
by adding wrapGAppsHook3 so that the GLib schemas are available at runtime, otherwise it will crash when a file dialog is invoked in an unpolluted environment.
---
 pkgs/by-name/ur/urh/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index 53f5cfa9c15c..bdb6a2efce6d 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -2,6 +2,7 @@
 , hackrf, rtl-sdr, airspy, limesuite, libiio
 , libbladeRF
 , qt5
+, wrapGAppsHook3
 , USRPSupport ? false, uhd }:
 
 python3Packages.buildPythonApplication rec {
@@ -15,7 +16,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-4Fe2+BUdnVdNQHqZeftXLabn/vTzgyynOtqy0rAb0Rk=";
   };
 
-  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+  nativeBuildInputs = [ qt5.wrapQtAppsHook wrapGAppsHook3 ];
   buildInputs = [ hackrf rtl-sdr airspy limesuite libiio libbladeRF ]
     ++ lib.optional USRPSupport uhd
     ++ lib.optional stdenv.hostPlatform.isLinux qt5.qtwayland;
