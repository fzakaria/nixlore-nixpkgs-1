From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cgdb: enable strictDeps
Date: Mon, 30 Dec 2024 08:28:10 +0000
Message-ID: <369323.patch.3de67e06c92d@nixpkgs.nixlore.dev>
In-Reply-To: <369323@nixpkgs.nixlore.dev>
References: <369323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369323/commits/3de67e06c92d9ea948ec3632359799cd09ee964e
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split up inputs into build and native build inputs and enable strict
dependencies. While at it, sort inputs alphabetically.
---
 pkgs/by-name/cg/cgdb/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cg/cgdb/package.nix b/pkgs/by-name/cg/cgdb/package.nix
index 91524004fce9..28997fde788b 100644
--- a/pkgs/by-name/cg/cgdb/package.nix
+++ b/pkgs/by-name/cg/cgdb/package.nix
@@ -2,9 +2,9 @@
   lib,
   stdenv,
   fetchurl,
+  flex,
   ncurses,
   readline,
-  flex,
   texinfo,
 }:
 
@@ -20,10 +20,15 @@ stdenv.mkDerivation rec {
   buildInputs = [
     ncurses
     readline
+  ];
+
+  nativeBuildInputs = [
     flex
     texinfo
   ];
 
+  strictDeps = true;
+
   meta = with lib; {
     description = "Curses interface to gdb";
     mainProgram = "cgdb";
