From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xterm.tests.musl: init
Date: Fri, 21 Feb 2025 19:49:14 +0000
Message-ID: <384027.patch.c76e00362f86@nixpkgs.nixlore.dev>
In-Reply-To: <384027@nixpkgs.nixlore.dev>
References: <384027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384027/commits/c76e00362f86c37fde047fc9bf59a1820acb6954
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would have caught the build regression introduced by
3bf2356 ("xterm: 390 -> 392 (#311472)"), and fixed by
5b2bbd8 ("Revert "xterm: patch from alpine to fix pty on musl"").

Taking over from Alyssa Ross due to age of PR and merge conflicts.

Link: https://github.com/NixOS/nixpkgs/pull/327357

Co-developed-by: Alyssa Ross <hi@alyssa.is>
Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/xt/xterm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 3949538776d7..5eb767f1ff86 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   makeWrapper,
   nixosTests,
+  pkgsCross,
   gitUpdater,
   enableDecLocator ? true,
 }:
@@ -95,6 +96,7 @@ stdenv.mkDerivation rec {
     tests = {
       customTest = nixosTests.xterm;
       standardTest = nixosTests.terminal-emulators.xterm;
+      musl = pkgsCross.musl64.xterm;
     };
 
     updateScript = gitUpdater {
