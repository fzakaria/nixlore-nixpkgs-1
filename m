From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncspot: use apple-sdk_11
Date: Thu, 14 Nov 2024 03:32:39 +0000
Message-ID: <355809.patch.371aadf3f981@nixpkgs.nixlore.dev>
In-Reply-To: <355809@nixpkgs.nixlore.dev>
References: <355809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355809/commits/371aadf3f98124e1c8cd830e30a313290f062acf
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a build failure on x86_64-darwin
---
 pkgs/by-name/nc/ncspot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nc/ncspot/package.nix b/pkgs/by-name/nc/ncspot/package.nix
index 46d346176116..9a3383f28775 100644
--- a/pkgs/by-name/nc/ncspot/package.nix
+++ b/pkgs/by-name/nc/ncspot/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   alsa-lib,
+  apple-sdk_11,
   config,
   dbus,
   fetchFromGitHub,
@@ -49,6 +50,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs =
     [ ncurses ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11
     ++ lib.optional stdenv.hostPlatform.isLinux openssl
     ++ lib.optional (withALSA || withRodio) alsa-lib
     ++ lib.optional withClipboard libxcb
