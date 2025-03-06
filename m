From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freerdp3: use new apple sdk pattern
Date: Thu, 06 Mar 2025 13:45:31 +0000
Message-ID: <387596.patch.b9c50ea3cd52@nixpkgs.nixlore.dev>
In-Reply-To: <387596@nixpkgs.nixlore.dev>
References: <387596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387596/commits/b9c50ea3cd5269e43f608db388025e6a3fb372ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/freerdp/3.nix            | 18 ------------------
 pkgs/top-level/all-packages.nix                |  5 +----
 2 files changed, 1 insertion(+), 22 deletions(-)

diff --git a/pkgs/applications/networking/remote/freerdp/3.nix b/pkgs/applications/networking/remote/freerdp/3.nix
index 9072f8549721..5c8de9b45f1c 100644
--- a/pkgs/applications/networking/remote/freerdp/3.nix
+++ b/pkgs/applications/networking/remote/freerdp/3.nix
@@ -51,11 +51,6 @@
   libopus,
   buildServer ? true,
   nocaps ? false,
-  AudioToolbox,
-  AVFoundation,
-  Carbon,
-  Cocoa,
-  CoreMedia,
   withUnfree ? false,
 
   # tries to compile and run generate_argument_docbook.c
@@ -154,13 +149,6 @@ stdenv.mkDerivation (finalAttrs: {
       wayland
       wayland-scanner
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      AudioToolbox
-      AVFoundation
-      Carbon
-      Cocoa
-      CoreMedia
-    ]
     ++ lib.optionals withUnfree [
       faac
     ];
@@ -205,12 +193,6 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
-  env.NIX_LDFLAGS = toString (
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      "-framework AudioToolbox"
-    ]
-  );
-
   passthru.tests = {
     inherit remmina;
     inherit gnome-remote-desktop;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83b12ea5784e..cc26ed0420c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13394,10 +13394,7 @@ with pkgs;
         inherit (darwin.apple_sdk.frameworks) AudioToolbox AVFoundation Carbon Cocoa CoreMedia;
         inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good;
       };
-      freerdp3 = callPackage ../applications/networking/remote/freerdp/3.nix {
-        stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv;
-        inherit (darwin.apple_sdk.frameworks) AudioToolbox AVFoundation Carbon Cocoa CoreMedia;
-      };
+      freerdp3 = callPackage ../applications/networking/remote/freerdp/3.nix {};
     })
     freerdp
     freerdp3
