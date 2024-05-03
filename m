From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] SDL2_sound: internalize `darwin`
Date: Fri, 03 May 2024 03:48:42 +0000
Message-ID: <308701.patch.6a53c4ce9f27@nixpkgs.nixlore.dev>
In-Reply-To: <308701@nixpkgs.nixlore.dev>
References: <308701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308701/commits/6a53c4ce9f27932706f9a33a1558c12644ecbfda
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_sound/package.nix | 9 +++++++--
 pkgs/top-level/all-packages.nix        | 4 ----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_sound/package.nix b/pkgs/by-name/sd/SDL2_sound/package.nix
index 056991c9aca4..14f57cb49eab 100644
--- a/pkgs/by-name/sd/SDL2_sound/package.nix
+++ b/pkgs/by-name/sd/SDL2_sound/package.nix
@@ -8,10 +8,15 @@
 , libmikmod
 , libvorbis
 , timidity
-, AudioToolbox
-, CoreAudio
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks)
+    AudioToolbox
+    CoreAudio
+  ;
+in
 stdenv.mkDerivation rec {
   pname = "SDL2_sound";
   version = "2.0.1";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0aa687f2360..49a9433366fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24318,10 +24318,6 @@ with pkgs;
     };
   });
 
-  SDL2_sound = callPackage ../by-name/sd/SDL2_sound/package.nix {
-    inherit (darwin.apple_sdk.frameworks) AudioToolbox CoreAudio;
-  };
-
   sdrplay = callPackage ../applications/radio/sdrplay { };
 
   sdrpp = callPackage ../applications/radio/sdrpp {
