From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aerogramme: add updateScript
Date: Fri, 04 Jul 2025 16:36:09 +0000
Message-ID: <422462.patch.1dda355c5629@nixpkgs.nixlore.dev>
In-Reply-To: <422462@nixpkgs.nixlore.dev>
References: <422462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422462/commits/1dda355c5629201fa71a18d78f4405360986e995
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6925171285ae040d01d2ee10e9b81727f4a27c33)
---
 pkgs/by-name/ae/aerogramme/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
index b28ebe1eb61c..6a695ee2109c 100644
--- a/pkgs/by-name/ae/aerogramme/package.nix
+++ b/pkgs/by-name/ae/aerogramme/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchgit,
+  nix-update-script,
   pkg-config,
   openssl,
 }:
@@ -35,6 +36,8 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Encrypted e-mail storage over Garage";
     homepage = "https://aerogramme.deuxfleurs.fr/";
