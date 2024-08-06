From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcumgr-client.updateScript: drop
Date: Tue, 06 Aug 2024 19:29:09 +0000
Message-ID: <332803.patch.fefab48bbb94@nixpkgs.nixlore.dev>
In-Reply-To: <332803@nixpkgs.nixlore.dev>
References: <332803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332803/commits/fefab48bbb94567fb3723c7c1f40391849aa466f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work.  I think it doesn't understand the Cargo.lock being
copied.  All it did for me when I ran it was update the version
number.
---
 pkgs/by-name/mc/mcumgr-client/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcumgr-client/package.nix b/pkgs/by-name/mc/mcumgr-client/package.nix
index d80bb6231ec1..5fa45ca23af6 100644
--- a/pkgs/by-name/mc/mcumgr-client/package.nix
+++ b/pkgs/by-name/mc/mcumgr-client/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  nix-update-script,
   pkg-config,
   udev,
   stdenv,
@@ -24,8 +23,6 @@ rustPlatform.buildRustPackage rec {
     lockFile = ./Cargo.lock;
   };
 
-  passthru.updateScript = nix-update-script { };
-
   postPatch = ''
     ln -s ${./Cargo.lock} Cargo.lock
   '';
