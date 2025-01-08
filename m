From: =?utf-8?q?Boris_Pr=C3=BC=C3=9Fmann?= <docbobo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] igir: 2.11.0 -> 3.0.2, adding darwin as supported platform
Date: Wed, 08 Jan 2025 17:03:40 +0000
Message-ID: <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
In-Reply-To: <372184@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184/commits/f8172fad46412f5b9e13bd48847eb73d1a17f553
X-GitHub-Login: docbobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igir/package.nix | 69 ++++++++++++++++++++++++--------
 1 file changed, 53 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
index 38bf62bf443c..8975b520e2d3 100644
--- a/pkgs/by-name/ig/igir/package.nix
+++ b/pkgs/by-name/ig/igir/package.nix
@@ -2,46 +2,83 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-
-  # for patching bundled 7z binary from the 7zip-bin node module
-  # at lib/node_modules/igir/node_modules/7zip-bin/linux/x64/7za
   autoPatchelfHook,
   stdenv,
+  SDL2,
+  libuv,
+  lz4,
+  #tests
+  runCommand,
+  igir,
+  nodejs,
 }:
-
 buildNpmPackage rec {
   pname = "igir";
-  version = "2.11.0";
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     owner = "emmercm";
     repo = "igir";
     rev = "v${version}";
-    hash = "sha256-NG0ZP8LOm7fZVecErTuLOfbp1yvXwHnwPkWTBzUJXWE=";
+    hash = "sha256-DYQn5VF6kBwN6wzImayVqftb28CzmRCUd0jqRExQdoY=";
   };
 
-  npmDepsHash = "sha256-ADIEzr6PkGaJz27GKSVyTsrbz5zbud7BUb+OXPtP1Vo=";
+  npmDepsHash = "sha256-/lbe5YgBb5VIX2Y7ZoCbrYyMchIb+3yZ1Rwp2JDuQfM=";
 
   # I have no clue why I have to do this
   postPatch = ''
     patchShebangs scripts/update-readme-help.sh
   '';
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+    SDL2
+    libuv
+    lz4
+  ];
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Fix chdman
+    find $out/lib/node_modules/igir/node_modules/@emmercm/ -name chdman -executable -type f \
+      -exec install_name_tool -change /opt/homebrew/opt/sdl2/lib/libSDL2-2.0.0.dylib ${SDL2}/lib/libSDL2-2.0.0.dylib {} \;
+
+    # Fix maxcso
+    find $out/lib/node_modules/igir/node_modules/@emmercm/ -name maxcso -executable -type f \
+      -exec install_name_tool -change /opt/homebrew/opt/libuv/lib/libuv.1.dylib ${libuv}/lib/libuv.1.dylib {} \;
+    find $out/lib/node_modules/igir/node_modules/@emmercm/ -name maxcso -executable -type f \
+      -exec install_name_tool -change /opt/homebrew/opt/lz4/lib/liblz4.1.dylib ${lz4.lib}/lib/liblz4.1.dylib {} \;
+  '';
 
-  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
+  passthru.tests =
+    let
+      igirDir = "${igir}/lib/node_modules/igir";
+      npxCmd = "${nodejs}/bin/npx";
+    in
+    {
+      chdman = runCommand "${pname}-chdman" { meta.timeout = 30; } ''
+        set +e
+        cd ${igirDir}
+        ${npxCmd} chdman > $out
+        grep -q "chdman - MAME Compressed Hunks of Data (CHD) manager" $out
+      '';
 
-  # from lib/node_modules/igir/node_modules/@node-rs/crc32-linux-x64-musl/crc32.linux-x64-musl.node
-  # Irrelevant to our use
-  autoPatchelfIgnoreMissingDeps = [ "libc.musl-x86_64.so.1" ];
+      maxcso = runCommand "${pname}-maxcso" { meta.timeout = 30; } ''
+        set +e
+        cd ${igirDir}
+        ${npxCmd} maxcso 2> $out
+        grep -q "maxcso v1.13.0" $out
+      '';
+    };
 
-  meta = with lib; {
+  meta = {
     description = "Video game ROM collection manager to help filter, sort, patch, archive, and report on collections on any OS";
     mainProgram = "igir";
     homepage = "https://igir.io";
     changelog = "https://github.com/emmercm/igir/releases/tag/${src.rev}";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ docbobo ];
+    platforms = with lib.platforms; linux ++ darwin;
   };
 }
