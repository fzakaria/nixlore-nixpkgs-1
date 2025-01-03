From: "Komo" <afiqquraisyzulkarnain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openutau: Provide desktop file
Date: Fri, 03 Jan 2025 01:44:13 +0000
Message-ID: <370443.patch.e058c9eb0d01@nixpkgs.nixlore.dev>
In-Reply-To: <370443@nixpkgs.nixlore.dev>
References: <370443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370443/commits/e058c9eb0d01ffcd28ac93fe5b94e0c7bcf54e40
X-GitHub-Login: asumbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/openutau/default.nix | 30 ++++++++++++++++++--
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/openutau/default.nix b/pkgs/applications/audio/openutau/default.nix
index d1cc40671cf1..b49f61bde195 100644
--- a/pkgs/applications/audio/openutau/default.nix
+++ b/pkgs/applications/audio/openutau/default.nix
@@ -6,6 +6,8 @@
 , dbus
 , fontconfig
 , portaudio
+, copyDesktopItems
+, makeDesktopItem
 }:
 
 buildDotnetModule rec {
@@ -19,6 +21,21 @@ buildDotnetModule rec {
     hash = "sha256-HE0KxPKU7tYZbYiCL8sm6I/NZiX0MJktt+5d6qB1A2E=";
   };
 
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "openutau";
+      desktopName = "OpenUtau";
+      startupWMClass = "openutau";  
+      icon = "openutau";
+      genericName = "Utau";
+      comment = "Open source UTAU successor";
+      exec = "OpenUtau";
+      categories = [ "Music" ];
+    })
+  ];
+
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
   dotnet-runtime = dotnetCorePackages.runtime_8_0;
 
@@ -58,9 +75,16 @@ buildDotnetModule rec {
          else if (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) then "linux-arm64"
          else if stdenv.hostPlatform.isDarwin then "osx"
          else null;
-  in lib.optionalString (runtime != null) ''
-    cp runtimes/${runtime}/native/libworldline${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/OpenUtau/
-  '';
+    shouldInstallResampler = lib.optionalString (runtime != null) ''
+      cp runtimes/${runtime}/native/libworldline${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/OpenUtau/
+    '';
+    shouldInstallDesktopItem = lib.optionalString stdenv.hostPlatform.isLinux ''
+      cp Logo/openutau.svg $out/share/icons/hicolor/scalable/apps
+    '';
+    in ''
+      ${shouldInstallResampler}
+      ${shouldInstallDesktopItem}
+    '';
 
   passthru.updateScript = ./update.sh;
 
