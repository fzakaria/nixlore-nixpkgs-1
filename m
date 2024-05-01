From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] simutrans: pak128.german: 2.3 -> 2.4
Date: Wed, 01 May 2024 23:52:17 +0000
Message-ID: <308395.patch.7b5cc0fc8292@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/7b5cc0fc8292436d8057710673139f8377b45180
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index d3cf08185423..64db82d492d7 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -230,9 +230,18 @@ let
           hash = "sha256-vQ8HZqwICB3CUGQW8NwEWGVA3anUbCOdj3BEV3lLLpk=";
         };
         "pak128.german" = {
-          url = "https://pak128-german.de/PAK128.german_2.3_beta.zip";
+          # note: unlike most packages, this is *not* the version included in the game's download script
+          #
+          # the game (124.3.1) includes version 2.3,
+          # but the pakset's readme recommends that version only for game 124.3
+          #
+          # https://pak128-german.de/inc/readme.html
+          #
+          # for game 124.3.1, it recommends version 2.4. so, we include that instead.
+
+          url = "https://pak128-german.de/PAK128.german_2.4_beta.zip";
           prefix = "/PAK128.german";
-          hash = "sha256-anWImSrS5ayjYzqVV7MY2VZ4dD/jLkhaavcZaufre+k=";
+          hash = "sha256-RunMn1kz1SvPDc2N6ffWPDV9A8U8DdzU5e+S0jm/0FY=";
         };
         "pak128.japan" = {
           fetcher = fetchcab;
