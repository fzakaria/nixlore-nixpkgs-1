From: "eriedaberrie" <eriedaberrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: fix bootstrap tarball with non-default steamroot
Date: Sat, 13 Apr 2024 07:00:28 +0000
Message-ID: <303787.patch.25fcab15545c@nixpkgs.nixlore.dev>
In-Reply-To: <303787@nixpkgs.nixlore.dev>
References: <303787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303787/commits/25fcab15545c5afb53724ed9021de71ae6d117fd
X-GitHub-Login: eriedaberrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the hardcoded Steam root in the bootstrap fixer, which lets it work
even if the user has moved their Steam root to somewhere other than the default
location.
---
 pkgs/games/steam/fhsenv.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 936a3510b31d..fbbaa8649369 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -60,8 +60,8 @@ let
   # bootstrap.tar.xz has 444 permissions, which means that simple deletes fail
   # and steam will not be able to start
   fixBootstrap = ''
-    if [ -r $HOME/.local/share/Steam/bootstrap.tar.xz ]; then
-      chmod +w $HOME/.local/share/Steam/bootstrap.tar.xz
+    if [ -r $HOME/.steam/steam/bootstrap.tar.xz ]; then
+      chmod +w $HOME/.steam/steam/bootstrap.tar.xz
     fi
   '';
 
