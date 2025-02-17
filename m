From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zipline: use native vips for compatibility with old CPUs
Date: Mon, 17 Feb 2025 18:09:34 +0000
Message-ID: <382884.patch.d2d7bef1d294@nixpkgs.nixlore.dev>
In-Reply-To: <382884@nixpkgs.nixlore.dev>
References: <382884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382884/commits/d2d7bef1d2943a8ce383cfd8ba1efa63fa3cdc9b
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/lovell/sharp/issues/2723

(cherry picked from commit b1162cad81bbb399fd5d12f825ce65f6e849bea4)
---
 pkgs/by-name/zi/zipline/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 7cb0e5448d5d..b48f86eadae7 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -8,6 +8,7 @@
   prisma-engines,
   ffmpeg,
   openssl,
+  vips,
   versionCheckHook,
   nix-update-script,
   nixosTests,
@@ -41,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rDm3LFFB65SdSfqABMZelhfx4Cq6u0EV3xdDp9lBR54=";
   };
 
+  buildInputs = [ vips ];
+
   nativeBuildInputs = [
     pnpm_9.configHook
     nodejs
@@ -84,6 +87,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  preFixup = ''
+    find $out -name libvips-cpp.so.42 -print0 | while read -d $'\0' libvips; do
+      echo replacing libvips at $libvips
+      rm $libvips
+      ln -s ${lib.getLib vips}/lib/libvips-cpp.so.42 $libvips
+    done
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/ziplinectl";
   versionCheckProgramArg = "--version";
