From: "Josh Rickmar" <jrick@zettaport.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oksh: link to ncurses
Date: Mon, 15 Apr 2024 03:26:14 +0000
Message-ID: <304163.patch.c0200c0d4efd@nixpkgs.nixlore.dev>
In-Reply-To: <304163@nixpkgs.nixlore.dev>
References: <304163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304163/commits/c0200c0d4efd2213416f92ff058a19cbeca636cc
X-GitHub-Login: jrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the ^L keybinding in emacs mode to properly clear the
screen.
---
 pkgs/shells/oksh/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/oksh/default.nix b/pkgs/shells/oksh/default.nix
index 0be401c0a1f2..391ccab4ea5f 100644
--- a/pkgs/shells/oksh/default.nix
+++ b/pkgs/shells/oksh/default.nix
@@ -1,4 +1,9 @@
-{ stdenv, lib, fetchFromGitHub, buildPackages }:
+{ stdenv
+, lib
+, fetchFromGitHub
+, buildPackages
+, ncurses
+}:
 
 stdenv.mkDerivation rec {
   pname = "oksh";
@@ -19,6 +24,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--no-strip" ];
 
+  buildInputs = [ ncurses ];
+
   meta = with lib; {
     description = "Portable OpenBSD ksh, based on the Public Domain Korn Shell (pdksh)";
     mainProgram = "oksh";
