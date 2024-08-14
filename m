From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nodejs: disable corepack for slim build
Date: Wed, 14 Aug 2024 16:41:03 +0000
Message-ID: <334662.patch.4957b7e5a725@nixpkgs.nixlore.dev>
In-Reply-To: <334662@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662/commits/4957b7e5a72566eb1883190ce91b0958091b12d0
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/default.nix | 31 ++++++++++++-------------
 pkgs/top-level/all-packages.nix         |  6 ++---
 2 files changed, 18 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index 73cf4d4a199b..21b85099bcc3 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -23,8 +23,6 @@
   libuv,
   icu,
   bash,
-
-  enableNpm ? true,
 }:
 
 let
@@ -130,7 +128,7 @@ let
       python ? python3,
     }:
     stdenv.mkDerivation (finalAttrs: {
-      pname = if enableNpm then "nodejs" else "nodejs-slim";
+      pname = if (!finalAttrs.slim) then "nodejs" else "nodejs-slim";
       inherit version;
 
       src = fetchurl {
@@ -140,6 +138,9 @@ let
 
       inherit patches;
 
+      # Used via finalAttrs to disable bundled npm and corepack.
+      slim = false;
+
       outputs = [
         "out"
         "include"
@@ -253,7 +254,10 @@ let
           "--emulator=${emulator}"
         ]
         ++ lib.optionals (lib.versionOlder version "19") [ "--without-dtrace" ]
-        ++ lib.optionals (!enableNpm) [ "--without-npm" ];
+        ++ lib.optionals finalAttrs.slim [
+          "--without-npm"
+          "--without-corepack"
+        ];
 
       configurePlatforms = [ ];
 
@@ -370,16 +374,11 @@ let
           $out/bin/node --completion-bash >node.bash
           installShellCompletion node.bash
         ''
-        + lib.optionalString enableNpm ''
-          mkdir -p $out/share/bash-completion/completions
-          ln -s $out/lib/node_modules/npm/lib/utils/completion.sh \
-            $out/share/bash-completion/completions/npm
-          for dir in "$out/lib/node_modules/npm/man/"*; do
-            mkdir -p $out/share/man/$(basename "$dir")
-            for page in "$dir"/*; do
-              ln -rs $page $out/share/man/$(basename "$dir")
-            done
-          done
+        + lib.optionalString (!finalAttrs.slim) ''
+          installShellCompletion --cmd npm \
+            "$out"/lib/node_modules/npm/lib/utils/completion.fish \
+            --bash "$out"/lib/node_modules/npm/lib/utils/completion.sh
+          installManPage "$out"/lib/node_modules/npm/man/man*/*
         ''
         # Some packages currently use Node.js as v8 library provider because the
         # actual v8 package is extremely outdated. This is wrong and we should
@@ -388,8 +387,8 @@ let
         # libv8 output in Nixpkgs.
         + builtins.readFile ./libv8.sh;
 
-      # Do not use _multioutDevs to avoid accidentally merging files from "$out"
-      # and "$libv8" under "$dev" output.
+      # Do not use _multioutDevs to avoid pre-fixup hook moving stuff from
+      # libv8 output.
       moveToDev = false;
       preFixup = ''
         moveToOutput include/node "''${!outputInclude}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dce94d295354..ee9c49fb5c44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9801,13 +9801,13 @@ with pkgs;
   nodejs-slim = nodejs-slim_20;
   corepack = hiPrio corepack_20;
 
-  nodejs-slim_18 = nodejs_18.override { enableNpm = false; };
+  nodejs-slim_18 = nodejs_18.overrideAttrs { slim = true; };
   corepack_18 = hiPrio (callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs_18; });
 
-  nodejs-slim_20 = nodejs_20.override { enableNpm = false; };
+  nodejs-slim_20 = nodejs_20.overrideAttrs { slim = true; };
   corepack_20 = hiPrio (callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs_20; });
 
-  nodejs-slim_22 = nodejs_22.override { enableNpm = false; };
+  nodejs-slim_22 = nodejs_22.overrideAttrs { slim = true; };
   corepack_22 = hiPrio (callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs_22; });
 
   # Update this when adding the newest nodejs major version!
