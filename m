From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84Extensions.xdebug: remove broken flag
Date: Fri, 29 Nov 2024 09:17:40 +0000
Message-ID: <360084.patch.65517c04a475@nixpkgs.nixlore.dev>
In-Reply-To: <360084@nixpkgs.nixlore.dev>
References: <360084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360084/commits/65517c04a475ac27b3739402cd70eef69b53b6d6
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Versions 3.4.0 and up are compatible with php 8.4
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
