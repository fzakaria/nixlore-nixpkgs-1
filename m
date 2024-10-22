From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] waybar-mpris: fix updateScript
Date: Tue, 22 Oct 2024 14:47:04 +0000
Message-ID: <350499.patch.63af512f47dd@nixpkgs.nixlore.dev>
In-Reply-To: <350499@nixpkgs.nixlore.dev>
References: <350499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350499/commits/63af512f47dd1f689789753499f48075869c5003
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old update script crashed
---
 pkgs/by-name/wa/waybar-mpris/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waybar-mpris/package.nix b/pkgs/by-name/wa/waybar-mpris/package.nix
index 4bb17ca0a58e..a628c11dfe86 100644
--- a/pkgs/by-name/wa/waybar-mpris/package.nix
+++ b/pkgs/by-name/wa/waybar-mpris/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchgit,
   buildGoModule,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
 buildGoModule {
@@ -22,7 +22,7 @@ buildGoModule {
     "-w"
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = with lib; {
     description = "Waybar component/utility for displaying and controlling MPRIS2 compliant media players individually";
