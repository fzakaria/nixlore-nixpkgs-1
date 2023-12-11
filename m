From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] davinci-resolve: add studioVariant
Date: Mon, 11 Dec 2023 15:36:54 +0000
Message-ID: <273578.patch.4aa2f7bb4934@nixpkgs.nixlore.dev>
In-Reply-To: <273578@nixpkgs.nixlore.dev>
References: <273578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273578/commits/4aa2f7bb49344bc90863066bed054ae8b37a107f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolve wants to write the license to `./.license` in the drv store
path. This obviously fails as it is read-only. Conveniently this is a
Bubblewrap-based FHS env, so we can bind-mount a reasonable dir from
$HOME to this path instead. Unfortunately, the dir needs to exist before
launching, so it must be manually created presently e.g.

    mkdir -p ~/.local/share/DaVinciResolve/license

At least the error is fairly obvious:

> bwrap: Can't find source path /home/user/.local/share/DaVinciResolve/license: No such file or directory

Without making the license writable, license activation will always give
a generic error—the actual problem was found with strace.

(cherry picked from commit fe45cd375a4b70fe761b188b77d81c4aabd85296)
---
 .../video/davinci-resolve/default.nix         | 24 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 4df89e99f25b..c660924fa981 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -22,12 +22,14 @@
 , aprutil
 , makeDesktopItem
 , copyDesktopItems
+
+, studioVariant ? false
 }:
 
 let
   davinci = (
     stdenv.mkDerivation rec {
-      pname = "davinci-resolve";
+      pname = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
       version = "18.6";
 
       nativeBuildInputs = [
@@ -47,7 +49,10 @@ let
         rec {
           outputHashMode = "recursive";
           outputHashAlgo = "sha256";
-          outputHash = "sha256-Rxe5ZiLpZbEf6yh7vdIrdjULqE8gyPRarMDDZiWwJCE=";
+          outputHash =
+            if studioVariant
+            then "sha256-QjjVb9IdZ1Vcyw/O3tP9cjxVTfRGC29tkp3KReyz63I="
+            else "sha256-Rxe5ZiLpZbEf6yh7vdIrdjULqE8gyPRarMDDZiWwJCE=";
 
           impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
@@ -57,7 +62,10 @@ let
           SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
           # Get linux.downloadId from HTTP response on https://www.blackmagicdesign.com/products/davinciresolve
-          DOWNLOADID = "cebf954f05a74eaeae6b6b14bcca7971";
+          DOWNLOADID =
+            if studioVariant
+            then "2cdeb3d6ccfb4e65add749acb36e659b"
+            else "cebf954f05a74eaeae6b6b14bcca7971";
           REFERID = "263d62f31cbb49e0868005059abcb0c9";
           SITEURL = "https://www.blackmagicdesign.com/api/register/us/download/${DOWNLOADID}";
 
@@ -77,7 +85,7 @@ let
             "street" = "Hogeweide 346";
             "state" = "Province of Utrecht";
             "city" = "Utrecht";
-            "product" = "DaVinci Resolve";
+            "product" = "DaVinci Resolve${if studioVariant then " Studio" else ""}";
           };
 
         } ''
@@ -112,7 +120,7 @@ let
       sourceRoot = ".";
 
       installPhase = let
-        appimageName = "DaVinci_Resolve_${version}_Linux.run";
+        appimageName = "DaVinci_Resolve_${lib.optionalString studioVariant "Studio_"}${version}_Linux.run";
       in ''
         runHook preInstall
 
@@ -165,7 +173,7 @@ let
   );
 in
 buildFHSEnv {
-  name = "davinci-resolve";
+  name = davinci.pname;
   targetPkgs = pkgs: with pkgs; [
     alsa-lib
     aprutil
@@ -217,6 +225,10 @@ buildFHSEnv {
     zlib
   ];
 
+  extraBwrapArgs = lib.optionals studioVariant [
+    "--bind \"$HOME\"/.local/share/DaVinciResolve/license ${davinci}/.license"
+  ];
+
   runScript = "${bash}/bin/bash ${
     writeText "davinci-wrapper"
     ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99fa3821e5fe..84d3e329696b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1763,6 +1763,8 @@ with pkgs;
 
   davinci-resolve = callPackage ../applications/video/davinci-resolve { };
 
+  davinci-resolve-studio = callPackage ../applications/video/davinci-resolve { studioVariant = true; };
+
   dolbybcsoftwaredecode = callPackage ../applications/audio/dolbybcsoftwaredecode { };
 
   donkey = callPackage ../tools/security/donkey { };
