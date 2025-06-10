From: "Joshua Leivenzon" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mimalloc: use `tag` and `finalAttrs`
Date: Tue, 10 Jun 2025 16:51:36 +0000
Message-ID: <415633.patch.bb832fe1145f@nixpkgs.nixlore.dev>
In-Reply-To: <415633@nixpkgs.nixlore.dev>
References: <415633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415633/commits/bb832fe1145f16aba922b8a66eb9c4f1e6859203
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: kirillrdy <kirillrdy@gmail.com>
Co-authored-by: SandaruKasa <sandarukasa@ya.ru>
---
 pkgs/by-name/mi/mimalloc/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
index 1c7f1e12eb43..dc3e89c7370d 100644
--- a/pkgs/by-name/mi/mimalloc/package.nix
+++ b/pkgs/by-name/mi/mimalloc/package.nix
@@ -10,14 +10,14 @@
 let
   soext = stdenv.hostPlatform.extensions.sharedLibrary;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mimalloc";
   version = "3.1.5";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "mimalloc";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "sha256-fk6nfyBFS1G0sJwUJVgTC1+aKd0We/JjsIYTO+IOfyg=";
   };
 
@@ -39,11 +39,11 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals secureBuild [ "-DMI_SECURE=ON" ]
   ++ lib.optionals stdenv.hostPlatform.isStatic [ "-DMI_BUILD_SHARED=OFF" ]
-  ++ lib.optionals (!doCheck) [ "-DMI_BUILD_TESTS=OFF" ];
+  ++ lib.optionals (!finalAttrs.doCheck) [ "-DMI_BUILD_TESTS=OFF" ];
 
   postInstall =
     let
-      rel = lib.versions.majorMinor version;
+      rel = lib.versions.majorMinor finalAttrs.version;
       suffix = if stdenv.hostPlatform.isLinux then "${soext}.${rel}" else ".${rel}${soext}";
     in
     ''
@@ -76,4 +76,4 @@ stdenv.mkDerivation rec {
       thoughtpolice
     ];
   };
-}
+})
