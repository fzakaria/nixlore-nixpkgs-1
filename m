From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitbutler: vendor libgit2
Date: Fri, 14 Feb 2025 15:42:00 +0000
Message-ID: <382079.patch.4b51c25e61a0@nixpkgs.nixlore.dev>
In-Reply-To: <382079@nixpkgs.nixlore.dev>
References: <382079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382079/commits/4b51c25e61a08d9246fc921e8029ebe78139644a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used in lieu of libgit2 v1.9.0 in 24.11
---
 pkgs/by-name/gi/gitbutler/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index fcaf71596538..946a9fdb7df8 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -10,7 +10,6 @@
   git,
   glib-networking,
   jq,
-  libgit2,
   makeBinaryWrapper,
   moreutils,
   nix-update-script,
@@ -84,7 +83,6 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs =
     [
-      libgit2
       openssl
     ]
     ++ lib.optional stdenv.hostPlatform.isDarwin curl
@@ -137,7 +135,6 @@ rustPlatform.buildRustPackage rec {
     TUBRO_BINARY_PATH = lib.getExe turbo;
 
     OPENSSL_NO_VENDOR = true;
-    LIBGIT2_NO_VENDOR = 1;
   };
 
   postInstall =
