From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nexusmods-app: add missing xdg-utils runtime dependency
Date: Tue, 30 Jul 2024 19:51:34 +0000
Message-ID: <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150/commits/631c290176cdb554b619a63704532f8013b8601e
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nexus-mods.github.io/NexusMods.App/users/SystemRequirements/#linux-dependencies
---
 pkgs/by-name/ne/nexusmods-app/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 4a4cb96b5626..3c311548baa8 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -9,6 +9,7 @@
   imagemagick,
   lib,
   runCommand,
+  xdg-utils,
   pname ? "nexusmods-app",
 }:
 let
@@ -96,6 +97,7 @@ buildDotnetModule (finalAttrs: {
   runtimeInputs = [
     _7zz
     desktop-file-utils
+    xdg-utils
   ];
 
   executables = [ "NexusMods.App" ];
