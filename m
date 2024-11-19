From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nzportable-quakec: split off into its own derivation
Date: Tue, 19 Nov 2024 08:50:00 +0000
Message-ID: <357199.patch.179dad49b5b9@nixpkgs.nixlore.dev>
In-Reply-To: <357199@nixpkgs.nixlore.dev>
References: <357199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357199/commits/179dad49b5b99cfff42a4fbea34d87c6fa2ed7e8
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzportable-quakec/package.nix | 64 +++++++++++++++++++
 pkgs/by-name/nz/nzportable/package.nix        | 14 ++--
 pkgs/by-name/nz/nzportable/quakec.nix         | 64 -------------------
 pkgs/by-name/nz/nzportable/update.nix         |  4 +-
 4 files changed, 73 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/nz/nzportable-quakec/package.nix
 delete mode 100644 pkgs/by-name/nz/nzportable/quakec.nix

diff --git a/pkgs/by-name/nz/nzportable-quakec/package.nix b/pkgs/by-name/nz/nzportable-quakec/package.nix
new file mode 100644
index 000000000000..863d76492579
--- /dev/null
+++ b/pkgs/by-name/nz/nzportable-quakec/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  python3,
+  fteqcc,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "nzp-quakec";
+  version = "0-unstable-2024-10-12-12-03-59";
+
+  src = fetchFromGitHub {
+    owner = "nzp-team";
+    repo = "quakec";
+    rev = "01e95c4dab91ce0e8b7387d2726d9ee307792ae7";
+    hash = "sha256-h4llx3tzeoI1aHLokM7NqkZJWuo6rcrmWfb0pDQL+zM=";
+  };
+
+  outputs = [
+    "out"
+    "fte"
+  ];
+
+  nativeBuildInputs = [ python3 ];
+
+  buildInputs = with python3.pkgs; [
+    colorama
+    fastcrc
+    pandas
+    fteqcc
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    python3 bin/qc_hash_generator.py -i tools/asset_conversion_table.csv -o source/server/hash_table.qc
+
+    mkdir -p build/{fte,standard}
+
+    fteqcc -srcfile progs/csqc.src
+    fteqcc -O3 -DFTE -srcfile progs/ssqc.src
+    fteqcc -O3 -srcfile progs/ssqc.src
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out $fte
+    cp -r build/standard/* $out
+    cp -r build/fte/* $fte
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "QuakeC repository for Nazi Zombies: Portable";
+    homepage = "https://github.com/nzp-team/quakec";
+    license = lib.licenses.gpl2Plus;
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/by-name/nz/nzportable/package.nix b/pkgs/by-name/nz/nzportable/package.nix
index cb6e4f927324..046b184d5e4c 100644
--- a/pkgs/by-name/nz/nzportable/package.nix
+++ b/pkgs/by-name/nz/nzportable/package.nix
@@ -2,10 +2,10 @@
   lib,
   callPackage,
   writeShellApplication,
+  nzportable-assets,
+  nzportable-quakec,
 }:
 let
-  assets = callPackage ./assets.nix { };
-  quakec = callPackage ./quakec.nix { };
   fteqw = callPackage ./fteqw.nix { };
 
   # We use the youngest version of all of the dependencies as the version number.
@@ -14,9 +14,9 @@ let
   dateString =
     lib.pipe
       [
-        assets
+        nzportable-assets
         fteqw
-        quakec
+        nzportable-quakec
       ]
       [
         # Find the youngest (most recently updated) version
@@ -33,7 +33,7 @@ writeShellApplication {
 
   text = ''
     runDir=''${XDG_DATA_HOME:-$HOME/.local/share}/nzportable
-    data=${assets.pc}
+    data=${nzportable-assets.pc}
 
     relinkGameFiles() {
       mkdir -p "$runDir"/nzp
@@ -43,7 +43,7 @@ writeShellApplication {
 
       # Link game files
       ln -s $data/default.fmf "$runDir"
-      ln -st "$runDir"/nzp $data/nzp/* ${quakec.fte}/*
+      ln -st "$runDir"/nzp $data/nzp/* ${nzportable-quakec.fte}/*
 
       # Write current version
       echo "${version}" > "$runDir"/nzp/version.txt
@@ -69,7 +69,7 @@ writeShellApplication {
     inherit version;
     passthru = {
       updateScript = callPackage ./update.nix { };
-      inherit assets quakec fteqw;
+      inherit fteqw;
     };
   };
 
diff --git a/pkgs/by-name/nz/nzportable/quakec.nix b/pkgs/by-name/nz/nzportable/quakec.nix
deleted file mode 100644
index 32fb863d7508..000000000000
--- a/pkgs/by-name/nz/nzportable/quakec.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  python3,
-  nzportable,
-}:
-stdenvNoCC.mkDerivation {
-  pname = "nzp-quakec";
-  version = "0-unstable-2024-10-12-12-03-59";
-
-  src = fetchFromGitHub {
-    owner = "nzp-team";
-    repo = "quakec";
-    rev = "01e95c4dab91ce0e8b7387d2726d9ee307792ae7";
-    hash = "sha256-h4llx3tzeoI1aHLokM7NqkZJWuo6rcrmWfb0pDQL+zM=";
-  };
-
-  outputs = [
-    "out"
-    "fte"
-  ];
-
-  nativeBuildInputs = [ python3 ];
-
-  buildInputs = with python3.pkgs; [
-    colorama
-    fastcrc
-    pandas
-    nzportable.fteqw
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    python3 bin/qc_hash_generator.py -i tools/asset_conversion_table.csv -o source/server/hash_table.qc
-
-    mkdir -p build/{fte,standard}
-
-    fteqcc -srcfile progs/csqc.src
-    fteqcc -O3 -DFTE -srcfile progs/ssqc.src
-    fteqcc -O3 -srcfile progs/ssqc.src
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out $fte
-    cp -r build/standard/* $out
-    cp -r build/fte/* $fte
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "QuakeC repository for Nazi Zombies: Portable";
-    homepage = "https://github.com/nzp-team/quakec";
-    license = lib.licenses.gpl2Plus;
-    platforms = with lib.platforms; linux ++ darwin;
-    maintainers = with lib.maintainers; [ pluiedev ];
-  };
-}
diff --git a/pkgs/by-name/nz/nzportable/update.nix b/pkgs/by-name/nz/nzportable/update.nix
index 12f44c0ebb25..8348ba8e5604 100644
--- a/pkgs/by-name/nz/nzportable/update.nix
+++ b/pkgs/by-name/nz/nzportable/update.nix
@@ -36,7 +36,7 @@ lib.getExe (writeShellApplication {
     }
 
     update nzportable.fteqw fteqw bleeding-edge
-    update nzportable.assets assets newest
-    update nzportable.quakec quakec bleeding-edge
+    update nzportable-assets assets newest
+    update nzportable-quakec quakec bleeding-edge
   '';
 })
