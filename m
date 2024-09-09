From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: drop gnome2.GConf dependency
Date: Mon, 09 Sep 2024 00:11:26 +0000
Message-ID: <340633.patch.e6aa2e950a90@nixpkgs.nixlore.dev>
In-Reply-To: <340633@nixpkgs.nixlore.dev>
References: <340633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340633/commits/e6aa2e950a90e5ce56f0943a45c3fd549292335d
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GConf depends on ORBit2 which no longer compiles on https://github.com/NixOS/nixpkgs/pull/340612

ORBit2 / GConf are EOL/Archived:

- https://gitlab.gnome.org/Archive/orbit2 (last commit on main branch 8 years ago)
- https://gitlab.gnome.org/Archive/gconf (last commit on main branch 8 years ago)
---
 pkgs/games/steam/fhsenv.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index e9bde7ded90e..5e3b7bfcbf6a 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -125,7 +125,6 @@ in buildFHSEnv rec {
     xorg.libXi
     xorg.libSM
     xorg.libICE
-    gnome2.GConf
     curl
     nspr
     nss
