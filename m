From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neovim: enable wasmtime
Date: Mon, 31 Mar 2025 11:02:01 +0000
Message-ID: <394870.patch.118804a27109@nixpkgs.nixlore.dev>
In-Reply-To: <394870@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870/commits/118804a271096a57b2d374198bbd74cf92eaa990
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 23ab00db9754..c7f939d7a847 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -24,6 +24,7 @@
   nodejs ? null,
   fish ? null,
   python3 ? null,
+  wasmtime_29,
 }:
 stdenv.mkDerivation (
   finalAttrs:
@@ -159,6 +160,7 @@ stdenv.mkDerivation (
       cmake
       gettext
       pkg-config
+      wasmtime_29
     ];
 
     # extra programs test via `make functionaltest`
@@ -177,8 +179,12 @@ stdenv.mkDerivation (
         pyEnv # for src/clint.py
       ];
 
+    # loosen the version requirement for wasmtime to use the nixpkgs version
+    postPatch = ''
+      sed -i -E 's/find_package\(Wasmtime [0-9.]+ EXACT REQUIRED\)/find_package\(Wasmtime REQUIRED\)/' ./src/nvim/CMakeLists.txt
+    ''
     # nvim --version output retains compilation flags and references to build tools
-    postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
       sed -i runtime/CMakeLists.txt \
         -e "s|\".*/bin/nvim|\${stdenv.hostPlatform.emulator buildPackages} &|g"
       sed -i src/nvim/po/CMakeLists.txt \
@@ -194,6 +200,7 @@ stdenv.mkDerivation (
       # third-party/CMakeLists.txt is not read at all.
       (lib.cmakeBool "USE_BUNDLED" false)
       (lib.cmakeBool "ENABLE_TRANSLATIONS" true)
+      (lib.cmakeBool "ENABLE_WASMTIME" true)
     ]
     ++ (
       if lua.pkgs.isLuaJIT then
