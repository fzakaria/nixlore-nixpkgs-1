From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiobookshelf: unpin nodejs
Date: Fri, 21 Mar 2025 13:40:27 +0000
Message-ID: <391869.patch.cde96fe1c9ee@nixpkgs.nixlore.dev>
In-Reply-To: <391869@nixpkgs.nixlore.dev>
References: <391869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391869/commits/cde96fe1c9ee2f6f35bc91e07238318f2df990a2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes core dumping
---
 pkgs/by-name/au/audiobookshelf/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index f7ec693a8fb4..23e328d7a4af 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   runCommand,
   buildNpmPackage,
-  nodejs_18,
+  nodejs,
   ffmpeg-full,
   nunicode,
   util-linux,
@@ -14,8 +14,6 @@
 }:
 
 let
-  nodejs = nodejs_18;
-
   source = builtins.fromJSON (builtins.readFile ./source.json);
   pname = "audiobookshelf";
 
