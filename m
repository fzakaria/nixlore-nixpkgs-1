From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoserver: fix invocation of update script
Date: Wed, 29 May 2024 10:07:40 +0000
Message-ID: <315582.patch.404d7798af8d@nixpkgs.nixlore.dev>
In-Reply-To: <315582@nixpkgs.nixlore.dev>
References: <315582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315582/commits/404d7798af8deb8d82d49e5656cf58f93d7070c2
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/geospatial/geoserver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/geospatial/geoserver/default.nix b/pkgs/servers/geospatial/geoserver/default.nix
index be4794d3db76..3ccdd5edc432 100644
--- a/pkgs/servers/geospatial/geoserver/default.nix
+++ b/pkgs/servers/geospatial/geoserver/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: rec {
           '';
         });
       tests.geoserver = nixosTests.geoserver;
-      passthru.updateScript = ./update.sh;
+      updateScript = ./update.sh;
     };
 
   meta = with lib; {
