From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] kotatogram-desktop: stop setting enableParallelBuilding explicitly
Date: Wed, 30 Oct 2024 11:51:22 +0000
Message-ID: <352359.patch.08d98865e889@nixpkgs.nixlore.dev>
In-Reply-To: <352359@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359/commits/08d98865e8894fbf857b08daf46d79abb882bf34
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's enabled by default anyway
---
 .../instant-messengers/telegram/kotatogram-desktop/default.nix  | 2 --
 .../instant-messengers/telegram/kotatogram-desktop/tg_owt.nix   | 2 --
 2 files changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index f0c3b4e98721..b4507e680aa0 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -149,8 +149,6 @@ stdenv.mkDerivation rec {
     libicns
   ]);
 
-  enableParallelBuilding = true;
-
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     NIX_CFLAGS_LINK = "-fuse-ld=lld";
   };
diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix
index 922efe2d7bf0..b78b071011fe 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix
@@ -109,7 +109,5 @@ stdenv.mkDerivation {
     ApplicationServices
   ]);
 
-  enableParallelBuilding = true;
-
   meta.license = lib.licenses.bsd3;
 }
