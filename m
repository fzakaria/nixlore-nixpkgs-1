From: =?utf-8?b?TWFjaWVqICd2ZXNpbScgS3VsacWEc2tp?= <vesim809@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imhex: set XDG_DATA_DIRS so imhex is able to find patter files
Date: Sun, 10 Nov 2024 03:40:48 +0000
Message-ID: <354906.patch.8b5459468498@nixpkgs.nixlore.dev>
In-Reply-To: <354906@nixpkgs.nixlore.dev>
References: <354906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354906/commits/8b545946849860acb07e545100f063c78028a7ba
X-GitHub-Login: vesim987
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imhex/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
index e8d0a11330f8..b8e84ccb95ea 100644
--- a/pkgs/by-name/im/imhex/package.nix
+++ b/pkgs/by-name/im/imhex/package.nix
@@ -82,6 +82,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   nativeBuildInputs =
     [
+      makeWrapper
       cmake
       llvmPackages.llvm
       python3
@@ -128,11 +129,14 @@ stdenv'.mkDerivation (finalAttrs: {
   ];
 
   # rsync is used here so we can not copy the _schema.json files
+
   postInstall =
     if stdenv.isLinux then
       ''
         mkdir -p $out/share/imhex
         rsync -av --exclude="*_schema.json" ${patterns_src}/{constants,encodings,includes,magic,nodes,patterns} $out/share/imhex
+        # without this imhex is not able to find pattern files
+        wrapProgram $out/bin/imhex --prefix XDG_DATA_DIRS : $out/share
       ''
     else if stdenv.isDarwin then
       ''
