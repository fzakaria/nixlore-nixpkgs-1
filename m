From: "Stefano Mazzucco" <stefano@curso.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qrencode: remove SDL2 to fix infinite recursion in tests
Date: Sat, 17 May 2025 07:50:57 +0000
Message-ID: <407835.patch.b8246ba626f8@nixpkgs.nixlore.dev>
In-Reply-To: <407835@nixpkgs.nixlore.dev>
References: <407835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407835/commits/b8246ba626f8c122e615b239985fc340d2eed27c
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix fails with an infinite recursion error When running the qrencode tests with
SDL2 in nativeCheckInputs.

Removing the dependency fixes the error and the tests still run successfully.
---
 pkgs/by-name/qr/qrencode/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/qr/qrencode/package.nix b/pkgs/by-name/qr/qrencode/package.nix
index 1194cc014ba7..fca976b41d14 100644
--- a/pkgs/by-name/qr/qrencode/package.nix
+++ b/pkgs/by-name/qr/qrencode/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  SDL2,
   libpng,
   libiconv,
   autoreconfHook,
@@ -37,8 +36,6 @@ stdenv.mkDerivation (finalAttrs: rec {
     libpng
   ];
 
-  nativeCheckInputs = [ SDL2 ];
-
   doCheck = false;
 
   checkPhase = ''
