From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "espup: Set passthru.updateScript"
Date: Wed, 09 Apr 2025 23:08:00 +0000
Message-ID: <397517.patch.1f066ccc53c0@nixpkgs.nixlore.dev>
In-Reply-To: <397517@nixpkgs.nixlore.dev>
References: <397517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397517/commits/1f066ccc53c0d24abb6e5ae67c1453df3ade319d
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4f0aca8b23fa21a3faac08b211faf7fa6ba5e388.
---
 pkgs/by-name/es/espup/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/es/espup/package.nix b/pkgs/by-name/es/espup/package.nix
index 7955b09a50a9..69b280ab5fe0 100644
--- a/pkgs/by-name/es/espup/package.nix
+++ b/pkgs/by-name/es/espup/package.nix
@@ -12,7 +12,6 @@
   darwin,
   testers,
   espup,
-  gitUpdater,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -68,7 +67,6 @@ rustPlatform.buildRustPackage rec {
       --zsh <($out/bin/espup completions zsh)
   '';
 
-  passthru.updateScript = gitUpdater { };
   passthru.tests.version = testers.testVersion {
     package = espup;
   };
