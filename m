From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xterm.tests.musl: init
Date: Mon, 15 Jul 2024 12:53:38 +0000
Message-ID: <327357.patch.9cd5101c6a4e@nixpkgs.nixlore.dev>
In-Reply-To: <327357@nixpkgs.nixlore.dev>
References: <327357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327357/commits/9cd5101c6a4efcb0fc6f0db8be1349353082bc34
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would have caught the build regression introduced by
3bf2356a5343 ("xterm: 390 -> 392 (#311472)"), and fixed by
5b2bbd8be584 ("Revert "xterm: patch from alpine to fix pty on musl"").
---
 pkgs/applications/terminal-emulators/xterm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/xterm/default.nix b/pkgs/applications/terminal-emulators/xterm/default.nix
index 5650910cd8a6..15c23dc2a8a2 100644
--- a/pkgs/applications/terminal-emulators/xterm/default.nix
+++ b/pkgs/applications/terminal-emulators/xterm/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, xorg, ncurses, freetype, fontconfig
-, pkg-config, makeWrapper, nixosTests, gitUpdater
+, pkg-config, makeWrapper, nixosTests, pkgsCross, gitUpdater
 , nix, gnused, coreutils, enableDecLocator ? true }:
 
 stdenv.mkDerivation rec {
@@ -78,6 +78,7 @@ stdenv.mkDerivation rec {
     tests = {
       customTest = nixosTests.xterm;
       standardTest = nixosTests.terminal-emulators.xterm;
+      musl = pkgsCross.musl64.xterm;
     };
 
     updateScript = gitUpdater {
