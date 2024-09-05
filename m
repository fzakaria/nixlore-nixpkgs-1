From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mpv: hide stdenv setting inside expression
Date: Thu, 05 Sep 2024 23:20:57 +0000
Message-ID: <339927.patch.ee5ab981fd0f@nixpkgs.nixlore.dev>
In-Reply-To: <339927@nixpkgs.nixlore.dev>
References: <339927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339927/commits/ee5ab981fd0f92b6d377c641f33ddbdcdbb903b5
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 11 +++++++----
 pkgs/top-level/all-packages.nix         |  1 -
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index f5b7ed866dab..fd345b5456cd 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -72,6 +72,7 @@
   zimg,
 
   overrideSDK,
+  swiftPackages, # TODO: set swift to match swiftPackages
 
   # Boolean
   alsaSupport ? stdenv.isLinux,
@@ -121,11 +122,13 @@ let
     ;
   luaEnv = lua.withPackages (ps: with ps; [ luasocket ]);
 
-  stdenv' =
-    if swiftSupport && stdenv.isDarwin && stdenv.isx86_64 then
-      overrideSDK stdenv "11.0" stdenv
+  stdenv' = let
+    stdenv'' = if stdenv.isDarwin then swiftPackages.stdenv else stdenv;
+  in
+    if swiftSupport && stdenv''.isDarwin && stdenv''.isx86_64 then
+      overrideSDK stdenv'' "11.0"
     else
-      stdenv;
+      stdenv'';
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "mpv";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b97c304de605..3e99c32d3581 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31933,7 +31933,6 @@ with pkgs;
   } // (config.mplayer or {}));
 
   mpv-unwrapped = callPackage ../applications/video/mpv {
-    stdenv = if stdenv.isDarwin then swiftPackages.stdenv else stdenv;
     inherit lua;
   };
 
