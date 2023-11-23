From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fancy: unstable-2021-10-11 -> unstable-2023-11-21
Date: Thu, 23 Nov 2023 11:06:42 +0000
Message-ID: <268845.c1824234942@nixpkgs.nixlore.dev>
In-Reply-To: <268845@nixpkgs.nixlore.dev>
References: <268845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268845#issuecomment-1824234942
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do:
```patch
From cf848307db37cbf65ba6c6de9ebc15eb92d95145 Mon Sep 17 00:00:00 2001
From: "Janik H." <janik@aq0.de>
Date: Thu, 23 Nov 2023 12:03:09 +0100
Subject: [PATCH] swaylock-fancy remove rec

---
 pkgs/applications/window-managers/sway/lock-fancy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/sway/lock-fancy.nix b/pkgs/applications/window-managers/sway/lock-fancy.nix
index 9ffef2259af1..72d92d2fd339 100644
--- a/pkgs/applications/window-managers/sway/lock-fancy.nix
+++ b/pkgs/applications/window-managers/sway/lock-fancy.nix
@@ -26,13 +26,13 @@ let
     fontconfig
     wmctrl
   ];
-in stdenv.mkDerivation rec {
+in stdenv.mkDerivation {
   pname = "swaylock-fancy";
   version = "unstable-2023-11-21";
 
   src = fetchFromGitHub {
     owner = "Big-B";
-    repo = pname;
+    repo = "swaylock-fancy";
     rev = "ff37ae3c6d0f100f81ff64fdb9d422c37de2f4f6";
     hash = "sha256-oS4YCbZOIrMP4QSM5eHWzTn18k3w2OnJ2k+64x/DnuM=";
   };
-- 
2.42.0
```
so we don't have the rec argument before the attribute set.
