From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] directx-shader-compiler: Include libdxil.so and dxv
Date: Sun, 25 May 2025 10:01:22 +0000
Message-ID: <410753.patch.e4e9c7200cb8@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/e4e9c7200cb86281d918a048a2830a212a8d63b3
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit closes #407788

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
(cherry picked from commit b31bb4443652de548eb9a95a03be1a764a5271a0)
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
