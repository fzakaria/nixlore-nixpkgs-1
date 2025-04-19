From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.libmateweather: disable location compression to fix loading data
Date: Sat, 19 Apr 2025 13:00:13 +0000
Message-ID: <400071.patch.41c7c5e2945d@nixpkgs.nixlore.dev>
In-Reply-To: <400071@nixpkgs.nixlore.dev>
References: <400071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400071/commits/41c7c5e2945d767d742a6085249690a62ba44686
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14133797f5710630c078a6ffc49587c9364796d2)
---
 pkgs/desktops/mate/libmateweather/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/mate/libmateweather/default.nix b/pkgs/desktops/mate/libmateweather/default.nix
index f2614417a174..f261d00c1097 100644
--- a/pkgs/desktops/mate/libmateweather/default.nix
+++ b/pkgs/desktops/mate/libmateweather/default.nix
@@ -12,7 +12,6 @@
   tzdata,
   mateUpdateScript,
 }:
-
 stdenv.mkDerivation rec {
   pname = "libmateweather";
   version = "1.28.0";
@@ -44,7 +43,6 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-zoneinfo-dir=${tzdata}/share/zoneinfo"
-    "--enable-locations-compression"
   ];
 
   preFixup = "rm -f $out/share/icons/mate/icon-theme.cache";
