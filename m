From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] heroic: use correct legendary package
Date: Thu, 20 Feb 2025 05:33:04 +0000
Message-ID: <383560.patch.c141b3bc3a26@nixpkgs.nixlore.dev>
In-Reply-To: <383560@nixpkgs.nixlore.dev>
References: <383560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383560/commits/c141b3bc3a26ad8b931c1d4bd557b0642169105f
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses its own fork of legendary, which fixes some major
breakages.
---
 pkgs/games/heroic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
index c14915ccdbd8..831ad9a75252 100644
--- a/pkgs/games/heroic/default.nix
+++ b/pkgs/games/heroic/default.nix
@@ -10,7 +10,7 @@
   electron,
   vulkan-helper,
   gogdl,
-  legendary-gl,
+  legendary-heroic,
   nile,
   comet-gog,
 }:
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p "$out/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux"
     ln -s \
       "${lib.getExe gogdl}" \
-      "${lib.getExe legendary-gl}" \
+      "${lib.getExe legendary-heroic}" \
       "${lib.getExe nile}" \
       "${lib.getExe comet-gog}" \
       "${lib.getExe vulkan-helper}" \
