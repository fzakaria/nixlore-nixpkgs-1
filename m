From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo4j: fix and enable strictDeps
Date: Tue, 20 May 2025 08:23:00 +0000
Message-ID: <408994.patch.c08e5ee6d925@nixpkgs.nixlore.dev>
In-Reply-To: <408994@nixpkgs.nixlore.dev>
References: <408994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408994/commits/c08e5ee6d92552fb0ac40a3c821aa2e70aadad47
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neo4j-admin is a bash script.
---
 pkgs/by-name/ne/neo4j/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
index a6f80296a53f..6d70883fe9d6 100644
--- a/pkgs/by-name/ne/neo4j/package.nix
+++ b/pkgs/by-name/ne/neo4j/package.nix
@@ -7,6 +7,7 @@
   openjdk17,
   which,
   gawk,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,6 +20,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bashNonInteractive ];
+  strictDeps = true;
 
   installPhase = ''
     mkdir -p "$out/share/neo4j"
