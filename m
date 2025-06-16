From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: run pre/postInstall hook
Date: Mon, 16 Jun 2025 07:59:41 +0000
Message-ID: <417163.patch.7ca04a135e4d@nixpkgs.nixlore.dev>
In-Reply-To: <417163@nixpkgs.nixlore.dev>
References: <417163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417163/commits/7ca04a135e4dfc19990d2b233ecbc785230e9173
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/ed/edk2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index eb5c260ea1cd..04b2905dee99 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -120,6 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -vp $out
     mv -v BaseTools $out
     mv -v edksetup.sh $out
@@ -128,6 +130,8 @@ stdenv.mkDerivation (finalAttrs: {
       chmod +x "$i"
       patchShebangs --build "$i"
     done
+
+    runHook postInstall
   '';
 
   enableParallelBuilding = true;
