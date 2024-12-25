From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lrcget: add passthru.updateScript
Date: Wed, 25 Dec 2024 17:33:19 +0000
Message-ID: <368164.patch.5ab4b4fadecb@nixpkgs.nixlore.dev>
In-Reply-To: <368164@nixpkgs.nixlore.dev>
References: <368164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368164/commits/5ab4b4fadecb51c8b4044d200755cace6368fe21
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
