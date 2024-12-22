From: "LemmusLemmus" <63229554+LemmusLemmus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sgt-puzzles: add help pages
Date: Sun, 22 Dec 2024 19:04:05 +0000
Message-ID: <367429.patch.87515e85f03d@nixpkgs.nixlore.dev>
In-Reply-To: <367429@nixpkgs.nixlore.dev>
References: <367429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367429/commits/87515e85f03ddd987abfa65974800e75d36c14f9
X-GitHub-Login: LemmusLemmus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without halibut, the help pages are not generated and the help menu for each game will only show an error message.
---
 pkgs/games/sgt-puzzles/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/sgt-puzzles/default.nix b/pkgs/games/sgt-puzzles/default.nix
index 43cccbdfb680..e22c3217103c 100644
--- a/pkgs/games/sgt-puzzles/default.nix
+++ b/pkgs/games/sgt-puzzles/default.nix
@@ -12,6 +12,7 @@
   wrapGAppsHook3,
   nixosTests,
   writeScript,
+  halibut,
   isMobile ? false,
 }:
 
@@ -36,6 +37,7 @@ stdenv.mkDerivation rec {
     perl
     pkg-config
     wrapGAppsHook3
+    halibut # For help pages
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString isMobile "-DSTYLUS_BASED";
