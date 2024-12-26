From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lrcget: add passthru.updateScript
Date: Thu, 26 Dec 2024 12:43:34 +0000
Message-ID: <368317.patch.6018445e8615@nixpkgs.nixlore.dev>
In-Reply-To: <368317@nixpkgs.nixlore.dev>
References: <368317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368317/commits/6018445e8615533e9170e562bb83526b85ca19c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ab4b4fadecb51c8b4044d200755cace6368fe21)
---
 pkgs/by-name/lr/lrcget/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
index fa71bb3e0de0..1cf6cebca767 100644
--- a/pkgs/by-name/lr/lrcget/package.nix
+++ b/pkgs/by-name/lr/lrcget/package.nix
@@ -14,6 +14,7 @@
   makeDesktopItem,
   alsa-lib,
   darwin,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "lrcget";
@@ -104,6 +105,8 @@ rustPlatform.buildRustPackage rec {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Utility for mass-downloading LRC synced lyrics for your offline music library";
     homepage = "https://github.com/tranxuanthang/lrcget";
