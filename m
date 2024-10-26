From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim: improve lpeg patch for darwin
Date: Sat, 26 Oct 2024 12:23:30 +0000
Message-ID: <351423.patch.81f060299c2c@nixpkgs.nixlore.dev>
In-Reply-To: <351423@nixpkgs.nixlore.dev>
References: <351423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351423/commits/81f060299c2ce3daeeb505265f6f26e51357010d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Carlos Hernandez <carlos@hrndz.ca>
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 9fbf3572cbb7..bc61215ad4e9 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -32,18 +32,26 @@ stdenv.mkDerivation (
     nvim-lpeg-dylib =
       luapkgs:
       if stdenv.hostPlatform.isDarwin then
+        let
+          luaLibDir = "$out/lib/lua/${lib.versions.majorMinor luapkgs.lua.luaversion}";
+        in
         (luapkgs.lpeg.overrideAttrs (oa: {
           preConfigure = ''
             # neovim wants clang .dylib
-            sed -i makefile -e "s/CC = gcc/CC = clang/"
-            sed -i makefile -e "s/-bundle/-dynamiclib/"
+            substituteInPlace Makefile \
+              --replace-fail "CC = gcc" "CC = clang" \
+              --replace-fail "-bundle" "-dynamiclib" \
+              --replace-fail "lpeg.so" "lpeg.dylib"
           '';
           preBuild = ''
             # there seems to be implicit calls to Makefile from luarocks, we need to
             # add a stage to build our dylib
             make macosx
-            mkdir -p $out/lib
-            mv lpeg.so $out/lib/lpeg.dylib
+            mkdir -p ${luaLibDir}
+            mv lpeg.dylib ${luaLibDir}/lpeg.dylib
+          '';
+          postInstall = ''
+            rm -f ${luaLibDir}/lpeg.so
           '';
           nativeBuildInputs =
             oa.nativeBuildInputs ++ (lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames);
