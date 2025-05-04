From: "Mateus Pereira" <98139059+redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] remove: redundant unpackPhase
Date: Sun, 04 May 2025 23:25:24 +0000
Message-ID: <404242.patch.919599cd7c71@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/919599cd7c71efdb141cc7fd7a8e0bc0b54b5a13
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed as dpkg will handle .deb files automatically.

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/sc/scalar/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
index 3dcdc07f0bd0..71e28fc777c5 100644
--- a/pkgs/by-name/sc/scalar/package.nix
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -24,13 +24,6 @@ stdenv.mkDerivation rec {
     copyDesktopItems
   ];
 
-  unpackPhase = ''
-    runHook preUnpack
-
-    dpkg-deb -x $src .
-
-    runHook postUnpack
-  '';
 
   installPhase = ''
     runHook preInstall
