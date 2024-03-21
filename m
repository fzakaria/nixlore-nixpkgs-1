From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] add image cache path to data path
Date: Thu, 21 Mar 2024 04:53:05 +0000
Message-ID: <297619.patch.c821ce121195@nixpkgs.nixlore.dev>
In-Reply-To: <297619@nixpkgs.nixlore.dev>
References: <297619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297619/commits/c821ce1211953967c3d06fb0ab9b64966f1288a5
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkwarden/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index fd0b69c06879..0fbd2545ef45 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -105,6 +105,7 @@ let
             EOF
             cp -r --no-preserve=mode ${linkwarden} $out
             ln -s "${dataStoragePath}" $out/data
+            ln -s "${dataStoragePath}/images" $out/.next/cache/images
             chmod a+x \
               $out/node_modules/prisma/build/index.js \
               $out/node_modules/.bin/playwright \
