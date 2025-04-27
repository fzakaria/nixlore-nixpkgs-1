From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vrcx: Mark non-x86_64 as broken
Date: Sun, 27 Apr 2025 00:37:25 +0000
Message-ID: <402174.patch.7c53b3b6960b@nixpkgs.nixlore.dev>
In-Reply-To: <402174@nixpkgs.nixlore.dev>
References: <402174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402174/commits/7c53b3b6960b953f27679737a5db27b276eedd51
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index b18ec869d545..e1c651982fdf 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -8,6 +8,7 @@
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
+  stdenv,
 }:
 let
   pname = "vrcx";
@@ -121,5 +122,6 @@ buildNpmPackage {
       ImSapphire
     ];
     platforms = lib.platforms.linux;
+    broken = !stdenv.hostPlatform.isx86_64;
   };
 }
