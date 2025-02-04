From: "Spy" <spy@cosmics.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] fix hash
Date: Tue, 04 Feb 2025 03:27:25 +0000
Message-ID: <379249.patch.0c76eb91f47c@nixpkgs.nixlore.dev>
In-Reply-To: <379249@nixpkgs.nixlore.dev>
References: <379249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379249/commits/0c76eb91f47ce0a438740a4b101cabf01eb56c90
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choreo/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/ch/choreo/package.nix b/pkgs/by-name/ch/choreo/package.nix
index eee0e2d339ac..c4784efd8a65 100644
--- a/pkgs/by-name/ch/choreo/package.nix
+++ b/pkgs/by-name/ch/choreo/package.nix
@@ -8,8 +8,6 @@
   nodejs_22,
   openssl,
   pkg-config,
-  wrapGAppsHook3,
-  gobject-introspection,
   at-spi2-atk,
   atkmm,
   cairo,
@@ -46,7 +44,7 @@ rustPlatform.buildRustPackage rec {
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
-    hash = lib.fakeHash;
+    hash = "sha256-/6vo0wei+a4Uz5qxhXkGJA6+gEJX8qjjVHzsArduK2Q=";
   };
 
   nativeBuildInputs =
@@ -57,9 +55,6 @@ rustPlatform.buildRustPackage rec {
       pnpm_9.configHook
 
       pkg-config
-      wrapGAppsHook3
-
-      gobject-introspection
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       rustPlatform.bindgenHook
