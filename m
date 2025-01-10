From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php8{1-4}Extensions.vld: update script use version branch
Date: Fri, 10 Jan 2025 20:35:02 +0000
Message-ID: <372742.patch.98b6250ab6a3@nixpkgs.nixlore.dev>
In-Reply-To: <372742@nixpkgs.nixlore.dev>
References: <372742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372742/commits/98b6250ab6a38f6daefa568ccfce34734af0b32b
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/vld/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/php-packages/vld/default.nix b/pkgs/development/php-packages/vld/default.nix
index 8aacb6734294..290350fc48af 100644
--- a/pkgs/development/php-packages/vld/default.nix
+++ b/pkgs/development/php-packages/vld/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPecl,
   fetchFromGitHub,
+  nix-update-script,
   php,
 }:
 
@@ -19,6 +20,8 @@ buildPecl {
   # Tests relies on PHP 7.0
   doCheck = false;
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Vulcan Logic Dumper hooks into the Zend Engine and dumps all the opcodes (execution units) of a script";
     homepage = "https://github.com/derickr/vld";
