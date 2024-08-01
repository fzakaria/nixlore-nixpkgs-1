From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpodder: package with support for the youtube-dl extension
Date: Thu, 01 Aug 2024 20:00:57 +0000
Message-ID: <331593.patch.1eea70a75a5e@nixpkgs.nixlore.dev>
In-Reply-To: <331593@nixpkgs.nixlore.dev>
References: <331593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331593/commits/1eea70a75a5e30429b07b7c1472a79e5ed1254a7
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gpodder ships support for subscribing to youtube feeds,
leveraging `youtube-dl` (or yt-dlp) for downloading items.
enable this from hamburger menu > extensions > youtube-dl.

see: <https://gpodder.github.io/docs/extensions/youtubedl.html>
---
 pkgs/by-name/gp/gpodder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gp/gpodder/package.nix b/pkgs/by-name/gp/gpodder/package.nix
index 678e119a8bb2..adad02f16cb7 100644
--- a/pkgs/by-name/gp/gpodder/package.nix
+++ b/pkgs/by-name/gp/gpodder/package.nix
@@ -63,6 +63,7 @@ python311Packages.buildPythonApplication rec {
     podcastparser
     html5lib
     mutagen
+    yt-dlp # for use by gpodder's builtin "youtube-dl" extension
   ];
 
   makeFlags = [
