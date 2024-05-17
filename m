From: "Andrey Shaat" <104313094+ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wildcard: fixes
Date: Fri, 17 May 2024 08:03:22 +0000
Message-ID: <312389.patch.495f9cee66ed@nixpkgs.nixlore.dev>
In-Reply-To: <312389@nixpkgs.nixlore.dev>
References: <312389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312389/commits/495f9cee66ed348141576ac2464c74b7d03f128d
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wildcard/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wildcard/package.nix b/pkgs/by-name/wi/wildcard/package.nix
index 803e2cfd3a83..533e754a39cb 100644
--- a/pkgs/by-name/wi/wildcard/package.nix
+++ b/pkgs/by-name/wi/wildcard/package.nix
@@ -25,16 +25,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-jOv0l1vnfDePWF7SAbsBFipPAONliPdc47xj79BJ+rc=";
   };
 
+  strictDeps = true;
+
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit (finalAttrs) src;
     hash = "sha256-RWEUS7WA/mKCjHLUvkdzsHGg9xQrEVGnvqncBTy1U8c=";
+    name = "wildcard-${finalAttrs.version}";
   };
 
   nativeBuildInputs = [
     blueprint-compiler
     cargo
     desktop-file-utils
-    libadwaita
     meson
     ninja
     pkg-config
@@ -43,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook4
   ];
 
+  buildInputs = [
+    libadwaita
+  ];
+
   meta = {
     description = "Test your regular expressions";
     longDescription = ''
