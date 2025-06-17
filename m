From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tty-solitaire: 1.3.1 -> 1.4.1
Date: Tue, 17 Jun 2025 03:30:03 +0000
Message-ID: <417420.patch.120629158d9d@nixpkgs.nixlore.dev>
In-Reply-To: <417420@nixpkgs.nixlore.dev>
References: <417420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417420/commits/120629158d9d8e9a76b52e46e6a31232148544cd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mpereira/tty-solitaire/compare/v1.3.1...v1.4.1
---
 pkgs/by-name/tt/tty-solitaire/package.nix | 25 +++++++----------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/tt/tty-solitaire/package.nix b/pkgs/by-name/tt/tty-solitaire/package.nix
index b4018375295d..fd6aa41e53e6 100644
--- a/pkgs/by-name/tt/tty-solitaire/package.nix
+++ b/pkgs/by-name/tt/tty-solitaire/package.nix
@@ -2,31 +2,20 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   ncurses,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tty-solitaire";
-  version = "1.3.1";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "mpereira";
     repo = "tty-solitaire";
-    rev = "v${version}";
-    sha256 = "sha256-zMLNWJieHxHALFQoSkdAxGbUBGuZnznLX86lI3P21F0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8lEF1P2aKh0D4moCu54Z4Tv9xLFkZJzFuXJLo7oF9MQ=";
   };
 
-  patches = [
-    # Patch pending upstream inclusion to support ncurses-6.3:
-    #  https://github.com/mpereira/tty-solitaire/pull/61
-    (fetchpatch {
-      name = "ncurses-6.3.patch";
-      url = "https://github.com/mpereira/tty-solitaire/commit/4d066c564d086ce272b78cb8f80717a7fb83c261.patch";
-      sha256 = "sha256-E1XVG0be6JH3K1y7UPap93s8xk8Nk0dKLdKHcJ7mA8E=";
-    })
-  ];
-
   postPatch = ''
     sed -i -e '/^CFLAGS *?= *-g *$/d' Makefile
   '';
@@ -38,12 +27,12 @@ stdenv.mkDerivation rec {
     "PREFIX=${placeholder "out"}"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Klondike Solitaire in your ncurses terminal";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     homepage = "https://github.com/mpereira/tty-solitaire";
     platforms = ncurses.meta.platforms;
     maintainers = [ ];
     mainProgram = "ttysolitaire";
   };
-}
+})
