From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libraw: Fix build for FreeBSD
Date: Thu, 06 Mar 2025 06:55:52 +0000
Message-ID: <387515.patch.4add78fa5024@nixpkgs.nixlore.dev>
In-Reply-To: <387515@nixpkgs.nixlore.dev>
References: <387515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387515/commits/4add78fa5024be0495bfbfab6979096acdad9630
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior art: https://github.com/freebsd/freebsd-ports/blob/213e698d9e1a97b532a69af3e27d8b1380149186/graphics/libraw/Makefile#L49
---
 pkgs/by-name/li/libraw/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index 700092119a7e..b16a69fea358 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
+    substituteInPlace libraw*.pc.in --replace-fail -lstdc++ ""
+  '';
+
   passthru.tests = {
     inherit imagemagick hdrmerge freeimage;
     inherit (python3.pkgs) rawkit;
