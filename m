From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyfin-ffmpeg: format using nixfmt
Date: Sat, 02 Nov 2024 16:46:41 +0000
Message-ID: <353168.patch.63f07b0d059e@nixpkgs.nixlore.dev>
In-Reply-To: <353168@nixpkgs.nixlore.dev>
References: <353168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353168/commits/63f07b0d059e1f12f0d51937bf1baae6e6d5deae
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/jellyfin-ffmpeg/default.nix     | 53 ++++++++++---------
 1 file changed, 28 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
index 16cd0663345d..147d5e8efe20 100644
--- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
+++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
@@ -1,7 +1,8 @@
-{ ffmpeg_7-full
-, fetchFromGitHub
-, fetchpatch
-, lib
+{
+  ffmpeg_7-full,
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
 }:
 
 let
@@ -16,28 +17,30 @@ in
     rev = "v${version}";
     hash = "sha256-cqyXQNx65eLEumOoSCucNpAqShMhiPqzsKc/GjKKQOA=";
   };
-}).overrideAttrs (old: {
-  pname = "jellyfin-ffmpeg";
+}).overrideAttrs
+  (old: {
+    pname = "jellyfin-ffmpeg";
 
-  configureFlags = old.configureFlags ++ [
-    "--extra-version=Jellyfin"
-    "--disable-ptx-compression" # https://github.com/jellyfin/jellyfin/issues/7944#issuecomment-1156880067
-  ];
+    configureFlags = old.configureFlags ++ [
+      "--extra-version=Jellyfin"
+      "--disable-ptx-compression" # https://github.com/jellyfin/jellyfin/issues/7944#issuecomment-1156880067
+    ];
 
-  postPatch = ''
-    for file in $(cat debian/patches/series); do
-      patch -p1 < debian/patches/$file
-    done
 
-    ${old.postPatch or ""}
-  '';
+    postPatch = ''
+      for file in $(cat debian/patches/series); do
+        patch -p1 < debian/patches/$file
+      done
 
-  meta = {
-    inherit (old.meta) license mainProgram;
-    changelog = "https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v${version}";
-    description = "${old.meta.description} (Jellyfin fork)";
-    homepage = "https://github.com/jellyfin/jellyfin-ffmpeg";
-    maintainers = with lib.maintainers; [ justinas ];
-    pkgConfigModules = [ "libavutil" ];
-  };
-})
+      ${old.postPatch or ""}
+    '';
+
+    meta = {
+      inherit (old.meta) license mainProgram;
+      changelog = "https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v${version}";
+      description = "${old.meta.description} (Jellyfin fork)";
+      homepage = "https://github.com/jellyfin/jellyfin-ffmpeg";
+      maintainers = with lib.maintainers; [ justinas ];
+      pkgConfigModules = [ "libavutil" ];
+    };
+  })
