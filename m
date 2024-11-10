From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] jellyfin-ffmpeg: format
Date: Sun, 10 Nov 2024 07:28:00 +0000
Message-ID: <354936.patch.9759ab342835@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936/commits/9759ab34283590c8241c0508afd996207b204a3b
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 50 +++++++++++----------
 1 file changed, 26 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index d4b91b57b1e7..e35ffbc8c32f 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -1,6 +1,7 @@
-{ ffmpeg
-, fetchFromGitHub
-, lib
+{
+  ffmpeg,
+  fetchFromGitHub,
+  lib,
 }:
 
 let
@@ -83,28 +84,29 @@ in
   buildPostproc = true;
   buildSwresample = true;
   buildSwscale = true;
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
+    postPatch = ''
+      for file in $(cat debian/patches/series); do
+        patch -p1 < debian/patches/$file
+      done
 
-    ${old.postPatch or ""}
-  '';
+      ${old.postPatch or ""}
+    '';
 
-  meta = {
-    inherit (old.meta) license mainProgram;
-    changelog = "https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v${version}";
-    description = "${old.meta.description} (Jellyfin fork)";
-    homepage = "https://github.com/jellyfin/jellyfin-ffmpeg";
-    maintainers = with lib.maintainers; [ justinas ];
-    pkgConfigModules = [ "libavutil" ];
-  };
-})
+    meta = {
+      inherit (old.meta) license mainProgram;
+      changelog = "https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v${version}";
+      description = "${old.meta.description} (Jellyfin fork)";
+      homepage = "https://github.com/jellyfin/jellyfin-ffmpeg";
+      maintainers = with lib.maintainers; [ justinas ];
+      pkgConfigModules = [ "libavutil" ];
+    };
+  })
