From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oneko: fix build by disabling some compiler warnings
Date: Sat, 28 Dec 2024 09:21:41 +0000
Message-ID: <368759.patch.d113675363d5@nixpkgs.nixlore.dev>
In-Reply-To: <368759@nixpkgs.nixlore.dev>
References: <368759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368759/commits/d113675363d5225edc27289aec70f73627a57721
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is old code, that will not change any time soon.
---
 pkgs/by-name/on/oneko/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/on/oneko/package.nix b/pkgs/by-name/on/oneko/package.nix
index 74eb7231fc8d..0f71603ef342 100644
--- a/pkgs/by-name/on/oneko/package.nix
+++ b/pkgs/by-name/on/oneko/package.nix
@@ -31,6 +31,13 @@ stdenv.mkDerivation rec {
     "BINDIR=$(out)/bin"
     "MANPATH=$(out)/share/man"
   ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-implicit-function-declaration"
+    "-Wno-endif-labels"
+    "-Wno-implicit-int"
+  ];
+
   installTargets = [
     "install"
     "install.man"
