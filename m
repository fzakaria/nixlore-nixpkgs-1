From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] torq: pin Go to version 1.22
Date: Sat, 23 Nov 2024 10:39:29 +0000
Message-ID: <358383.patch.1d5b602d86d2@nixpkgs.nixlore.dev>
In-Reply-To: <358383@nixpkgs.nixlore.dev>
References: <358383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358383/commits/1d5b602d86d25848c8b4e6643b7c5d197d3b1c1d
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source doesn't build with a newer version and the source for newer versions
isn't available.
---
 pkgs/by-name/to/torq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/torq/package.nix b/pkgs/by-name/to/torq/package.nix
index 6995995dc0ad..a99c92d01a46 100644
--- a/pkgs/by-name/to/torq/package.nix
+++ b/pkgs/by-name/to/torq/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo122Module,
   buildNpmPackage,
   fetchFromGitHub,
 }:
@@ -34,7 +34,7 @@ let
     '';
   };
 in
-buildGoModule rec {
+buildGo122Module rec {
   inherit pname version src;
 
   vendorHash = "sha256-bvisI589Gq9IdyJEqI+uzs3iDPOTUkq95P3n/KoFhF0=";
