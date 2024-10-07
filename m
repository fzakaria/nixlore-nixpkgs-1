From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] tuxguitar: use finalAttrs pattern
Date: Mon, 07 Oct 2024 06:45:51 +0000
Message-ID: <347022.patch.e72eb22590ba@nixpkgs.nixlore.dev>
In-Reply-To: <347022@nixpkgs.nixlore.dev>
References: <347022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347022/commits/e72eb22590baf1d1cfae0d8ed7b721242eb3e9e7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/music/tuxguitar/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/music/tuxguitar/default.nix b/pkgs/applications/editors/music/tuxguitar/default.nix
index 7c853967218f..5dc2f9c0a6cd 100644
--- a/pkgs/applications/editors/music/tuxguitar/default.nix
+++ b/pkgs/applications/editors/music/tuxguitar/default.nix
@@ -26,12 +26,12 @@ let
         sha256 = "sha256-mj5wVQlY2xFzdulvMdb5Qb5HGwr7RElzIkpOLjaAfGA=";
       };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "1.5.5";
   pname = "tuxguitar";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}-linux-${metadata.arch}.tar.gz";
+    url = "mirror://sourceforge/tuxguitar/tuxguitar-${finalAttrs.version}-linux-${metadata.arch}.tar.gz";
     sha256 = metadata.sha256;
   };
 
@@ -78,4 +78,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ ardumont ];
     platforms = lib.platforms.linux;
   };
-}
+})
