From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mpv: refactor stdenv' setting
Date: Thu, 05 Sep 2024 23:20:58 +0000
Message-ID: <339927.patch.2c6884906ba8@nixpkgs.nixlore.dev>
In-Reply-To: <339927@nixpkgs.nixlore.dev>
References: <339927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339927/commits/2c6884906ba804f5d3eda2a5b6e679a6635ffd40
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index fd345b5456cd..bfdc4df54da4 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -122,13 +122,14 @@ let
     ;
   luaEnv = lua.withPackages (ps: with ps; [ luasocket ]);
 
-  stdenv' = let
-    stdenv'' = if stdenv.isDarwin then swiftPackages.stdenv else stdenv;
-  in
-    if swiftSupport && stdenv''.isDarwin && stdenv''.isx86_64 then
-      overrideSDK stdenv'' "11.0"
+  stdenv' =
+    if stdenv.isDarwin then
+      if swiftSupport && stdenv.isx86_64 then
+        overrideSDK swiftPackages.stdenv "11.0"
+      else
+        swiftPackages.stdenv
     else
-      stdenv'';
+      stdenv;
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "mpv";
