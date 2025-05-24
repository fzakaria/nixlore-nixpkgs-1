From: "Stefano Mazzucco" <stefano@curso.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qrencode: remove SDL2 to fix infinite recursion in tests
Date: Sat, 24 May 2025 16:53:37 +0000
Message-ID: <410581.patch.da540558947b@nixpkgs.nixlore.dev>
In-Reply-To: <410581@nixpkgs.nixlore.dev>
References: <410581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410581/commits/da540558947be1e6af6f99ab27df3e599471e403
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix fails with an infinite recursion error When running the qrencode tests with
SDL2 in nativeCheckInputs.

Removing the dependency fixes the error and the tests still run successfully.

(cherry picked from commit b8246ba626f8c122e615b239985fc340d2eed27c)
---
 pkgs/development/libraries/qrencode/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/qrencode/default.nix b/pkgs/development/libraries/qrencode/default.nix
index 19ea6c39376d..a5d74ac914d6 100644
--- a/pkgs/development/libraries/qrencode/default.nix
+++ b/pkgs/development/libraries/qrencode/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  SDL2,
   libpng,
   libiconv,
   libobjc,
@@ -38,8 +37,6 @@ stdenv.mkDerivation (finalAttrs: rec {
     libpng
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libobjc ];
 
-  nativeCheckInputs = [ SDL2 ];
-
   doCheck = false;
 
   checkPhase = ''
