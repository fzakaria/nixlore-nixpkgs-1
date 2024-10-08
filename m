From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katawa-shoujo: Fetch from archive.org
Date: Tue, 08 Oct 2024 10:42:11 +0000
Message-ID: <347271.patch.3196b4ae7bcf@nixpkgs.nixlore.dev>
In-Reply-To: <347271@nixpkgs.nixlore.dev>
References: <347271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347271/commits/3196b4ae7bcfa59751e0e60d8afba4adbdb5d34d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Download speed has been unbearable since the migration to fhs.sh and their CDN. Go via archive.org instead.

Upstream CDN is 30 kB/s for me, 300 kB/s for someone else I asked. archive.org lets me pull at more than 300 kB/s, sometimes up to 1 or 2 MB/s. Not lightning-fast either, but better.

(cherry picked from commit 6476f11bc66b29dbc1d26cce5158501c6966a5b7)
---
 pkgs/games/katawa-shoujo/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/katawa-shoujo/default.nix b/pkgs/games/katawa-shoujo/default.nix
index 8e24966fc9ae..18aa00d0e16e 100644
--- a/pkgs/games/katawa-shoujo/default.nix
+++ b/pkgs/games/katawa-shoujo/default.nix
@@ -31,11 +31,13 @@ let
   stdenv = stdenvNoCC;
   srcDetails = rec {
     x86_64-linux = {
+      archiveDate = "20240825224413";
       urlSuffix = "%5blinux-x86%5d%5b18161880%5d.tar.bz2";
       hash = "sha256-7FoFz88dWYHs2/pxkEwnmiFeeb3+slayrWknEJoAB9o=";
     };
     i686-linux = x86_64-linux;
     x86_64-darwin = {
+      archiveDate = "20240825224411";
       urlSuffix = "%5bmac%5d%5b1DFC84A6%5d.dmg";
       hash = "sha256-Sc5BAlpJsffjcNrZ8+VU3n7G10DoqDKQn/leHDW32Y8=";
     };
@@ -46,7 +48,7 @@ stdenv.mkDerivation rec {
   version = "1.3.1";
 
   src = fetchurl {
-    url = "https://cdn.fhs.sh/ks/bin/gold_${version}/%5b4ls%5d_katawa_shoujo_${version}-${srcDetails.urlSuffix}";
+    url = "https://web.archive.org/web/${srcDetails.archiveDate}/https://cdn.fhs.sh/ks/bin/gold_${version}/%5b4ls%5d_katawa_shoujo_${version}-${srcDetails.urlSuffix}";
     inherit (srcDetails) hash;
   };
 
