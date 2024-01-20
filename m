From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] xonsh-unwrapped: incorporate into xonsh wrapper
Date: Sat, 20 Jan 2024 15:56:24 +0000
Message-ID: <282368.patch.ddd70204288a@nixpkgs.nixlore.dev>
In-Reply-To: <282368@nixpkgs.nixlore.dev>
References: <282368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282368/commits/ddd70204288ad1590beea5f0989a4db4b2af66f0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/xonsh/wrapper.nix   | 19 +++++++++----------
 pkgs/top-level/aliases.nix      |  1 +
 pkgs/top-level/all-packages.nix |  1 -
 3 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/shells/xonsh/wrapper.nix b/pkgs/shells/xonsh/wrapper.nix
index 7868404ca5fb..1882a3096635 100644
--- a/pkgs/shells/xonsh/wrapper.nix
+++ b/pkgs/shells/xonsh/wrapper.nix
@@ -1,24 +1,23 @@
-{ runCommand
-, xonsh-unwrapped
-, lib
+{ lib
+, callPackage
 , extraPackages ? (ps: [ ])
+, runCommand
 }:
 
 let
-  xonsh = xonsh-unwrapped;
-  inherit (xonsh.passthru) python;
+  xonsh-unwrapped = callPackage ./unwrapped.nix { };
+  inherit (xonsh-unwrapped.passthru) python;
 
   pythonEnv = python.withPackages (ps: [
-    (ps.toPythonModule xonsh)
+    (ps.toPythonModule xonsh-unwrapped)
   ] ++ extraPackages ps);
-
 in
-runCommand "${xonsh.pname}-${xonsh.version}"
+runCommand "xonsh-${xonsh-unwrapped.version}"
 {
-  inherit (xonsh) pname version meta passthru;
+  inherit (xonsh-unwrapped) pname version meta passthru;
 } ''
   mkdir -p $out/bin
-  for bin in ${lib.getBin xonsh}/bin/*; do
+  for bin in ${lib.getBin xonsh-unwrapped}/bin/*; do
     ln -s ${pythonEnv}/bin/$(basename "$bin") $out/bin/
   done
 ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ed5f2afd2372..4af273b937ba 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1117,6 +1117,7 @@ mapAliases ({
   xdg_utils = xdg-utils; # Added 2021-02-01
   xineLib = xine-lib; # Added 2021-04-27
   xineUI = xine-ui; # Added 2021-04-27
+  xonsh-unwrapped = throw "'xonsh-unwrapped' was incorporated into xonsh code; call xonsh directly instead."; # Added 2024-01-20
   xtrt = throw "xtrt has been removed due to being abandoned"; # Added 2023-05-25
   xulrunner = firefox-unwrapped; # Added 2023-11-03
   xvfb_run = xvfb-run; # Added 2021-05-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aba287f8f6e2..b3bc3dea3ed8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15416,7 +15416,6 @@ with pkgs;
   rush = callPackage ../shells/rush { };
 
   xonsh = callPackage ../shells/xonsh/wrapper.nix { };
-  xonsh-unwrapped = callPackage ../shells/xonsh/unwrapped.nix { };
 
   zsh = callPackage ../shells/zsh { };
 
