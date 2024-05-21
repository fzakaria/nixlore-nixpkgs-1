From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katawa-shoujo: Fix src url
Date: Tue, 21 May 2024 20:04:21 +0000
Message-ID: <313472.patch.faf70c9a8bf1@nixpkgs.nixlore.dev>
In-Reply-To: <313472@nixpkgs.nixlore.dev>
References: <313472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313472/commits/faf70c9a8bf14ab24ff0fa8f7c811cdf4b549e33
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fleeting Heart Studios (from the Katawa Shoujo: Re-Engineered project) has taken over maintenance of the
original Katawa Shoujo's website[1]. The download links have been moved to their CDN.

[1]: https://www.fhs.sh/articles/ks-domain-press-release
---
 pkgs/games/katawa-shoujo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/katawa-shoujo/default.nix b/pkgs/games/katawa-shoujo/default.nix
index e549fbbcf963..8e24966fc9ae 100644
--- a/pkgs/games/katawa-shoujo/default.nix
+++ b/pkgs/games/katawa-shoujo/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   version = "1.3.1";
 
   src = fetchurl {
-    url = "https://dl.katawa-shoujo.com/gold_${version}/%5b4ls%5d_katawa_shoujo_${version}-${srcDetails.urlSuffix}";
+    url = "https://cdn.fhs.sh/ks/bin/gold_${version}/%5b4ls%5d_katawa_shoujo_${version}-${srcDetails.urlSuffix}";
     inherit (srcDetails) hash;
   };
 
