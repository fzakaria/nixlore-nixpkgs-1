From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] freedv: use new apple sdk pattern
Date: Thu, 09 Jan 2025 20:48:36 +0000
Message-ID: <372482.patch.6635523f69ca@nixpkgs.nixlore.dev>
In-Reply-To: <372482@nixpkgs.nixlore.dev>
References: <372482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372482/commits/6635523f69ca497e8a50cbdd586d9b466a49c558
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedv/package.nix | 32 ++++++++++--------------------
 pkgs/top-level/all-packages.nix    |  1 -
 2 files changed, 10 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index 2db88792a3a8..dce3838e2c2f 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -18,10 +18,6 @@
   wxGTK32,
   sioclient,
   pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
-  AppKit,
-  AVFoundation,
-  Cocoa,
-  CoreMedia,
 }:
 
 stdenv.mkDerivation rec {
@@ -53,24 +49,16 @@ stdenv.mkDerivation rec {
       darwin.autoSignDarwinBinariesHook
     ];
 
-  buildInputs =
-    [
-      codec2
-      libsamplerate
-      libsndfile
-      lpcnetfreedv
-      speexdsp
-      hamlib_4
-      wxGTK32
-      sioclient
-    ]
-    ++ (if pulseSupport then [ libpulseaudio ] else [ portaudio ])
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      AppKit
-      AVFoundation
-      Cocoa
-      CoreMedia
-    ];
+  buildInputs = [
+    codec2
+    libsamplerate
+    libsndfile
+    lpcnetfreedv
+    speexdsp
+    hamlib_4
+    wxGTK32
+    sioclient
+  ] ++ (if pulseSupport then [ libpulseaudio ] else [ portaudio ]);
 
   cmakeFlags = [
     "-DUSE_INTERNAL_CODEC2:BOOL=FALSE"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f00f848ff953..93106351e6e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13649,7 +13649,6 @@ with pkgs;
   };
 
   freedv = callPackage ../by-name/fr/freedv/package.nix {
-    inherit (darwin.apple_sdk.frameworks) AppKit AVFoundation Cocoa CoreMedia;
     codec2 = codec2.override {
       freedvSupport = true;
     };
