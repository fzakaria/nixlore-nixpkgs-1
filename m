From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php81Extensions.vld: mark broken
Date: Fri, 10 Jan 2025 20:35:01 +0000
Message-ID: <372742.patch.57f180a70d04@nixpkgs.nixlore.dev>
In-Reply-To: <372742@nixpkgs.nixlore.dev>
References: <372742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372742/commits/57f180a70d041dc17f13f2e1209a8db2765b5846
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/vld/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/vld/default.nix b/pkgs/development/php-packages/vld/default.nix
index 3c7aaee8ae62..8aacb6734294 100644
--- a/pkgs/development/php-packages/vld/default.nix
+++ b/pkgs/development/php-packages/vld/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPecl,
   fetchFromGitHub,
+  php,
 }:
 
 buildPecl {
@@ -23,5 +24,6 @@ buildPecl {
     homepage = "https://github.com/derickr/vld";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ gaelreyrol ];
+    broken = lib.versionOlder php.version "8.2";
   };
 }
