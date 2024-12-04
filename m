From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] php84Extensions.yaml: fix build inputs after strictDeps = true
Date: Wed, 04 Dec 2024 19:43:54 +0000
Message-ID: <361855.patch.b383b9babdf3@nixpkgs.nixlore.dev>
In-Reply-To: <361855@nixpkgs.nixlore.dev>
References: <361855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361855/commits/b383b9babdf39f7d090980330495ca274251c04a
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/yaml/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/yaml/default.nix b/pkgs/development/php-packages/yaml/default.nix
index e3fec9a5d885..bb890a7fd350 100644
--- a/pkgs/development/php-packages/yaml/default.nix
+++ b/pkgs/development/php-packages/yaml/default.nix
@@ -1,7 +1,6 @@
 {
   buildPecl,
   lib,
-  pkg-config,
   libyaml,
 }:
 
@@ -13,8 +12,7 @@ buildPecl {
 
   configureFlags = [ "--with-yaml=${libyaml.dev}" ];
 
-  nativeBuildInputs = [
-    pkg-config
+  buildInputs = [
     libyaml
   ];
 
