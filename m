From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] php85Extensions.imap: mark as broken
Date: Fri, 04 Jul 2025 06:18:59 +0000
Message-ID: <422308.patch.7c9bec759098@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308/commits/7c9bec759098d5f5545da0f1f7714afa70e7b71b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/imap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/imap/default.nix b/pkgs/development/php-packages/imap/default.nix
index b37e6e6c6b28..c7b9d33b2517 100644
--- a/pkgs/development/php-packages/imap/default.nix
+++ b/pkgs/development/php-packages/imap/default.nix
@@ -9,6 +9,7 @@
   pcre2,
   pkg-config,
   uwimap,
+  php,
 }:
 
 let
@@ -56,5 +57,6 @@ buildPecl {
     homepage = "https://pecl.php.net/package/imap";
     license = lib.licenses.php301;
     teams = [ lib.teams.php ];
+    broken = lib.versionAtLeast php.version "8.5";
   };
 }
