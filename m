From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] refactor(extract-darwin-app): remove unused derivationFunction
Date: Fri, 05 Jul 2024 01:09:38 +0000
Message-ID: <324701.patch.565a65a1c90c@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/565a65a1c90c58cc2d121e586c08ea00e247b52f
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/extract-darwin-app/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/build-support/extract-darwin-app/default.nix b/pkgs/build-support/extract-darwin-app/default.nix
index d348c101ec4e..31b86926ddd4 100644
--- a/pkgs/build-support/extract-darwin-app/default.nix
+++ b/pkgs/build-support/extract-darwin-app/default.nix
@@ -34,10 +34,8 @@
   wrapBinary ? false
 , /** The meta attribute passed to mkDerivation */
   packageMeta ? { }
-, /** Can use a custom function e.g stdenvNoCC.mkDerivation */
-  derivationFunction ? stdenv.mkDerivation
 }:
-derivationFunction
+stdenv.mkDerivation
   # .dmg extracts have multiple folders
   # the unpack phase requires only one folder
 {
