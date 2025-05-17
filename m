From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] directx-shader-compiler: Include libdxil.so and dxv
Date: Sat, 17 May 2025 15:19:19 +0000
Message-ID: <408014.patch.b31bb4443652@nixpkgs.nixlore.dev>
In-Reply-To: <408014@nixpkgs.nixlore.dev>
References: <408014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408014/commits/b31bb4443652de548eb9a95a03be1a764a5271a0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit closes #407788

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/tools/graphics/directx-shader-compiler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/directx-shader-compiler/default.nix b/pkgs/tools/graphics/directx-shader-compiler/default.nix
index 1b961436ad4b..c2c4c004d823 100644
--- a/pkgs/tools/graphics/directx-shader-compiler/default.nix
+++ b/pkgs/tools/graphics/directx-shader-compiler/default.nix
@@ -45,8 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin $out/lib $dev/include
-    mv bin/dxc* $out/bin/
-    mv lib/libdxcompiler.so* lib/libdxcompiler.*dylib $out/lib/
+    mv bin/{dxc,dxv}* $out/bin/
+    mv lib/lib*.so* lib/lib*.*dylib $out/lib/
     cp -r $src/include/dxc $dev/include/
     runHook postInstall
   '';
