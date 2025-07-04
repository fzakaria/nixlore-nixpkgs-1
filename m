From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] php85Extensions.amqp: mark as broken
Date: Fri, 04 Jul 2025 06:18:56 +0000
Message-ID: <422308.patch.11b0c81db63d@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308/commits/11b0c81db63de8ee2aef5624adbac23fb86dcdec
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/amqp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
index b27663e75875..d5fe2952e76e 100644
--- a/pkgs/development/php-packages/amqp/default.nix
+++ b/pkgs/development/php-packages/amqp/default.nix
@@ -3,6 +3,7 @@
   lib,
   rabbitmq-c,
   fetchFromGitHub,
+  php,
 }:
 
 let
@@ -29,5 +30,6 @@ buildPecl {
     license = lib.licenses.php301;
     homepage = "https://github.com/php-amqp/php-amqp";
     teams = [ lib.teams.php ];
+    broken = lib.versionAtLeast php.version "8.5";
   };
 }
