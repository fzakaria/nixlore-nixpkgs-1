From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] trealla: remove update script
Date: Sun, 19 May 2024 21:04:44 +0000
Message-ID: <312990.patch.3b12d3ea94ee@nixpkgs.nixlore.dev>
In-Reply-To: <312990@nixpkgs.nixlore.dev>
References: <312990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312990/commits/3b12d3ea94ee6ecd37d2a6d54e7e1ec2710b5f31
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not working as expected, since r-ryantm did not update the expressions.
---
 pkgs/by-name/tr/trealla/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/tr/trealla/package.nix b/pkgs/by-name/tr/trealla/package.nix
index 002d6222d604..7eb6837a999b 100644
--- a/pkgs/by-name/tr/trealla/package.nix
+++ b/pkgs/by-name/tr/trealla/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
   libffi,
   openssl,
   readline,
@@ -69,8 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkFlags = [ "test" ] ++ lib.optionals checkLeaks [ "leaks" ];
 
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
   meta = {
     homepage = "https://trealla-prolog.github.io/trealla/";
     description = "A compact, efficient Prolog interpreter written in ANSI C";
