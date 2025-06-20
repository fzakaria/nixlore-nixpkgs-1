From: "Stefano Mazzucco" <stefano@curso.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] qrencode: remove SDL2 to fix infinite recursion in tests
Date: Fri, 20 Jun 2025 07:41:00 +0000
Message-ID: <418358.patch.208a43164924@nixpkgs.nixlore.dev>
In-Reply-To: <418358@nixpkgs.nixlore.dev>
References: <418358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418358/commits/208a43164924b3136dc67cea1da6e29dbc120b1a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix fails with an infinite recursion error When running the qrencode tests with
SDL2 in nativeCheckInputs.

Removing the dependency fixes the error and the tests still run successfully.

(cherry picked from commit b8246ba626f8c122e615b239985fc340d2eed27c)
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
