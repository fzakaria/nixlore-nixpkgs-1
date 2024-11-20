From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fishnet: add passthru.tests.version
Date: Wed, 20 Nov 2024 09:31:08 +0000
Message-ID: <357516.patch.bbaf0abf9ce8@nixpkgs.nixlore.dev>
In-Reply-To: <357516@nixpkgs.nixlore.dev>
References: <357516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357516/commits/bbaf0abf9ce813abc09697349c73feb2cb62e453
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fishnet/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fi/fishnet/package.nix b/pkgs/by-name/fi/fishnet/package.nix
index 61e04c267a33..4c72784dbea1 100644
--- a/pkgs/by-name/fi/fishnet/package.nix
+++ b/pkgs/by-name/fi/fishnet/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   fetchurl,
+  testers,
+  fishnet,
 }:
 
 let
@@ -39,6 +41,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-Fb28XNhCt88PFnJ4s0I80L/rLJtBTEZ8Xd/68MYFoLs=";
 
+  passthru.tests.version = testers.testVersion {
+    package = fishnet;
+  };
+
   meta = with lib; {
     description = "Distributed Stockfish analysis for lichess.org";
     homepage = "https://github.com/lichess-org/fishnet";
