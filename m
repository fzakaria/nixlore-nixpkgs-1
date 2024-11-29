From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84Extensions.xdebug: remove broken flag
Date: Fri, 29 Nov 2024 09:20:16 +0000
Message-ID: <360086.patch.07f3c7aba247@nixpkgs.nixlore.dev>
In-Reply-To: <360086@nixpkgs.nixlore.dev>
References: <360086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360086/commits/07f3c7aba247431957917d2ee97825db34a9520d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Versions 3.4.0 and up are compatible with php 8.4

(cherry picked from commit 65517c04a475ac27b3739402cd70eef69b53b6d6)
---
 pkgs/development/php-packages/xdebug/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/php-packages/xdebug/default.nix b/pkgs/development/php-packages/xdebug/default.nix
index cd340771376e..1fa38229d7a1 100644
--- a/pkgs/development/php-packages/xdebug/default.nix
+++ b/pkgs/development/php-packages/xdebug/default.nix
@@ -1,7 +1,6 @@
 {
   buildPecl,
   lib,
-  php,
   fetchFromGitHub,
 }:
 
@@ -30,6 +29,5 @@ buildPecl {
     homepage = "https://xdebug.org/";
     license = lib.licenses.php301;
     maintainers = lib.teams.php.members;
-    broken = lib.versionAtLeast php.version "8.4";
   };
 }
