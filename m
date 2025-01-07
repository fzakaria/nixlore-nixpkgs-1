From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libedit: run autoreconfHook
Date: Tue, 07 Jan 2025 08:19:31 +0000
Message-ID: <371722.patch.07cee321f1c6@nixpkgs.nixlore.dev>
In-Reply-To: <371722@nixpkgs.nixlore.dev>
References: <371722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371722/commits/07cee321f1c6ea241e46a599caa12a1b5dee40eb
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated configure script will not generate dynamic libriares
on OpenBSD when building cross. Run autoreconfHook to give us dynamic
libraires on OpenBSD
---
 pkgs/by-name/li/libedit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libedit/package.nix b/pkgs/by-name/li/libedit/package.nix
index 92248a806d25..12bd2e966a1e 100644
--- a/pkgs/by-name/li/libedit/package.nix
+++ b/pkgs/by-name/li/libedit/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   ncurses,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./01-cygwin.patch
   ];
 
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
   propagatedBuildInputs = [
     ncurses
   ];
