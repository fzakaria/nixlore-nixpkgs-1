From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mpv: use overrideSDK instead of darwin.apple_sdk_11_0.callPackage
Date: Thu, 05 Sep 2024 23:20:56 +0000
Message-ID: <339927.patch.bb9827644bf3@nixpkgs.nixlore.dev>
In-Reply-To: <339927@nixpkgs.nixlore.dev>
References: <339927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339927/commits/bb9827644bf3a5dda22918e5aa320dee80ac7486
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 12 +++---------
 pkgs/top-level/all-packages.nix         |  2 +-
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 5b255be9a1a5..f5b7ed866dab 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -71,6 +71,8 @@
   xcbuild,
   zimg,
 
+  overrideSDK,
+
   # Boolean
   alsaSupport ? stdenv.isLinux,
   archiveSupport ? true,
@@ -119,17 +121,9 @@ let
     ;
   luaEnv = lua.withPackages (ps: with ps; [ luasocket ]);
 
-  overrideSDK =
-    platform: version:
-    platform // lib.optionalAttrs (platform ? darwinMinVersion) { darwinMinVersion = version; };
-
   stdenv' =
     if swiftSupport && stdenv.isDarwin && stdenv.isx86_64 then
-      stdenv.override (old: {
-        buildPlatform = overrideSDK old.buildPlatform "11.0";
-        hostPlatform = overrideSDK old.hostPlatform "11.0";
-        targetPlatform = overrideSDK old.targetPlatform "11.0";
-      })
+      overrideSDK stdenv "11.0" stdenv
     else
       stdenv;
 in
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc9a79c6c780..b97c304de605 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31932,7 +31932,7 @@ with pkgs;
     libdvdnav = libdvdnav_4_2_1;
   } // (config.mplayer or {}));
 
-  mpv-unwrapped = darwin.apple_sdk_11_0.callPackage ../applications/video/mpv {
+  mpv-unwrapped = callPackage ../applications/video/mpv {
     stdenv = if stdenv.isDarwin then swiftPackages.stdenv else stdenv;
     inherit lua;
   };
