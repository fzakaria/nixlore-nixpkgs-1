From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/42] media-downloader: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:44 +0000
Message-ID: <579597.patch.28c4242edc56@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/28c4242edc567833eafa73d86510be2efccc7c58
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091944.ziWYo_kIwJbomxM3M12sw-fpWbjumwQprOCYYi75AF0@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/me/media-downloader/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/me/media-downloader/package.nix b/pkgs/by-name/me/media-downloader/package.nix
index 40d869645657..87c6005a9487 100644
--- a/pkgs/by-name/me/media-downloader/package.nix
+++ b/pkgs/by-name/me/media-downloader/package.nix
@@ -60,6 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.makeBinPath extraPackages)
   ];
 
+  # CMake installs the metainfo only for Flatpak builds (`BUILD_FLATPAK`)
+  postInstall = ''
+    install -Dm644 ../src/flatpak/io.github.mhogomchungu.media-downloader.metainfo.xml -t $out/share/metainfo
+  '';
+
   meta = {
     description = "Qt/C++ GUI front end for yt-dlp and others";
     longDescription = ''
