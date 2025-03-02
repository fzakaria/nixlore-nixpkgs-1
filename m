From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.openswoole: mark as broken on 8.1
Date: Sun, 02 Mar 2025 18:39:23 +0000
Message-ID: <386446.patch.1f70a34c85db@nixpkgs.nixlore.dev>
In-Reply-To: <386446@nixpkgs.nixlore.dev>
References: <386446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386446/commits/1f70a34c85dbb406d1b35f55ec9fb82ab438b0e9
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/openswoole/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
index c7b8b5e2a94d..2b4e107b91b9 100644
--- a/pkgs/development/php-packages/openswoole/default.nix
+++ b/pkgs/development/php-packages/openswoole/default.nix
@@ -35,6 +35,6 @@ buildPecl {
       You can use the sync or async, Coroutine API to write whole applications or create thousands of light weight Coroutines within one Linux process.
     '';
     maintainers = teams.php.members;
-    broken = lib.versionAtLeast php.version "8.4";
+    broken = lib.versionOlder php.version "8.2";
   };
 }
