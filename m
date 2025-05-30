From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edopro: Switch to projectignis for card image downloads
Date: Fri, 30 May 2025 12:33:31 +0000
Message-ID: <412326.patch.066be510d930@nixpkgs.nixlore.dev>
In-Reply-To: <412326@nixpkgs.nixlore.dev>
References: <412326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412326/commits/066be510d93016861a435ec37618ea99eeedc4c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was pointed out to me that the ygoprodeck owner is not a fan of sims using their hosted images,
especially not in an automated manner.

(cherry picked from commit 7c21bc7b9db823c1204119934ff8e6437945dc4a)
---
 pkgs/by-name/ed/edopro/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
index a19f90aed995..0093f27fd1a7 100644
--- a/pkgs/by-name/ed/edopro/package.nix
+++ b/pkgs/by-name/ed/edopro/package.nix
@@ -37,11 +37,10 @@
   zenity,
   covers_url ? "https://pics.projectignis.org:2096/pics/cover/{}.jpg",
   fields_url ? "https://pics.projectignis.org:2096/pics/field/{}.png",
-  # While ygoprodeck has higher quality images, "spamming" of their api results in a ban.
-  # Thats why this link can change since it's compiled into the program, However it will
-  # download assets when needed so it is unlikely to get banned. Unless you search the
-  # card list with no filters of any kind. When testing use ProjectIgnis' website instead.
-  pics_url ? "https://images.ygoprodeck.com/images/cards/{}.jpg",
+  # While ygoprodeck has higher quality images:
+  # 1. automated downloads for sims via their API are discouraged by the owner
+  # 2. images for prerelease cards are unavailable on their service
+  pics_url ? "https://pics.projectignis.org:2096/pics/{}.jpg",
 }:
 let
   archLabel =
