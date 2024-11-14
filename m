From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncspot: migrate to new darwin SDK pattern
Date: Thu, 14 Nov 2024 03:32:38 +0000
Message-ID: <355809.patch.8fe9076af772@nixpkgs.nixlore.dev>
In-Reply-To: <355809@nixpkgs.nixlore.dev>
References: <355809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355809/commits/8fe9076af772de5f2bee1926bde937c0962f3c5f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/354146
---
 pkgs/by-name/nc/ncspot/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncspot/package.nix b/pkgs/by-name/nc/ncspot/package.nix
index 85ababb6044b..46d346176116 100644
--- a/pkgs/by-name/nc/ncspot/package.nix
+++ b/pkgs/by-name/nc/ncspot/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   alsa-lib,
   config,
-  darwin,
   dbus,
   fetchFromGitHub,
   libpulseaudio,
@@ -51,7 +50,6 @@ rustPlatform.buildRustPackage rec {
   buildInputs =
     [ ncurses ]
     ++ lib.optional stdenv.hostPlatform.isLinux openssl
-    ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Cocoa
     ++ lib.optional (withALSA || withRodio) alsa-lib
     ++ lib.optional withClipboard libxcb
     ++ lib.optional withCover ueberzug
