From: "jan" <jan.lellmann@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] davinci-resolve: fix desktop item
Date: Fri, 03 Jan 2025 20:54:47 +0000
Message-ID: <370719.patch.69635afa17ba@nixpkgs.nixlore.dev>
In-Reply-To: <370719@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719/commits/69635afa17ba9ac4f36333a03266b1a3177203a8
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the mimeTypes, startupNotify and terminal settings to the
desktop item as in the original binary distribution.
---
 pkgs/by-name/da/davinci-resolve/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 7894290be5f3..5e081a15de03 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -303,11 +303,14 @@ symlinkJoin {
 
     (makeDesktopItem {
       name = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
-      desktopName = "Davinci Resolve${lib.optionalString studioVariant " Studio"}";
+      desktopName = "DaVinci Resolve${lib.optionalString studioVariant " Studio"}";
       genericName = "Video Editor";
       exec = "${resolveWrapper}/bin/davinci-resolve${lib.optionalString studioVariant "-studio"}";
       icon = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
       comment = "Professional video editing, color, effects and audio post-processing";
+      mimeTypes = ["application/x-resolveproj"];
+      startupNotify = true;
+      terminal = false;
       categories = [
         "AudioVideo"
         "AudioVideoEditing"
