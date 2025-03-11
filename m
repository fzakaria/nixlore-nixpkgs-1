From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nexusmods-app.tests: remove
Date: Tue, 11 Mar 2025 14:57:34 +0000
Message-ID: <388999.patch.92edc3b32616@nixpkgs.nixlore.dev>
In-Reply-To: <388999@nixpkgs.nixlore.dev>
References: <388999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388999/commits/92edc3b32616c69a9fa5d8b421ba4a7e9c4046a1
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests currently do not work, due to issues running the app's CLI
in a nix build environment:
- The CLI always starts or connects to an existing main app process
- The main app process requires network access (or cached files)
- The main app process (usually?) requires a display
---
 pkgs/by-name/ne/nexusmods-app/package.nix | 41 +----------------------
 1 file changed, 1 insertion(+), 40 deletions(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index d49e972513cc..9397357f2b6d 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -8,8 +8,6 @@
   fetchgit,
   imagemagick,
   lib,
-  makeFontsConf,
-  runCommand,
   xdg-utils,
   nix-update-script,
   pname ? "nexusmods-app",
@@ -146,44 +144,7 @@ buildDotnetModule (finalAttrs: {
       "NexusMods.Games.FOMOD.Tests.FomodXmlInstallerTests.InstallsFilesSimple_UsingRar"
     ];
 
-  passthru = {
-    tests =
-      let
-        runTest =
-          name: script:
-          runCommand "${pname}-test-${name}"
-            {
-              nativeBuildInputs = [ finalAttrs.finalPackage ];
-              FONTCONFIG_FILE = makeFontsConf {
-                fontDirectories = [ ];
-              };
-            }
-            ''
-              export XDG_DATA_HOME="$PWD/data"
-              export XDG_STATE_HOME="$PWD/state"
-              export XDG_CACHE_HOME="$PWD/cache"
-              mkdir -p "$XDG_DATA_HOME" "$XDG_STATE_HOME" "$XDG_CACHE_HOME"
-              # TODO: on error, print $XDG_STATE_HOME/NexusMods.App/Logs/nexusmods.app.main.current.log
-              ${script}
-              touch $out
-            '';
-      in
-      {
-        serve = runTest "serve" ''
-          NexusMods.App
-        '';
-        help = runTest "help" ''
-          NexusMods.App --help
-        '';
-        associate-nxm = runTest "associate-nxm" ''
-          NexusMods.App associate-nxm
-        '';
-        list-tools = runTest "list-tools" ''
-          NexusMods.App list-tools
-        '';
-      };
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     mainProgram = "NexusMods.App";
