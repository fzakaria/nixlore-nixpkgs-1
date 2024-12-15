From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sm64ex: migrate to pkgs/by-name
Date: Sun, 15 Dec 2024 19:39:04 +0000
Message-ID: <365424.patch.8248382fdd6a@nixpkgs.nixlore.dev>
In-Reply-To: <365424@nixpkgs.nixlore.dev>
References: <365424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365424/commits/8248382fdd6a43d36f4ae75a0c8d0521cc9f818c
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/sm64ex/package.nix | 86 +++++++++++++++++++++++++++++
 pkgs/games/sm64ex/default.nix      | 10 ----
 pkgs/games/sm64ex/generic.nix      | 87 ------------------------------
 pkgs/games/sm64ex/sm64ex.nix       | 32 -----------
 pkgs/top-level/all-packages.nix    |  4 --
 5 files changed, 86 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/by-name/sm/sm64ex/package.nix
 delete mode 100644 pkgs/games/sm64ex/default.nix
 delete mode 100644 pkgs/games/sm64ex/generic.nix
 delete mode 100644 pkgs/games/sm64ex/sm64ex.nix

diff --git a/pkgs/by-name/sm/sm64ex/package.nix b/pkgs/by-name/sm/sm64ex/package.nix
new file mode 100644
index 000000000000..7a2ea046d59a
--- /dev/null
+++ b/pkgs/by-name/sm/sm64ex/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  python3,
+  pkg-config,
+  audiofile,
+  SDL2,
+  hexdump,
+  sm64baserom,
+  region ? "us",
+  _60fps ? true,
+}:
+let
+  baseRom = (sm64baserom.override { inherit region; }).romPath;
+in
+stdenv.mkDerivation (finalAttrs: {
+
+  pname = "sm64ex";
+  version = "0-unstable-2024-07-04";
+
+  src = fetchFromGitHub {
+    owner = "sm64pc";
+    repo = "sm64ex";
+    rev = "20bb444562aa1dba79cf6adcb5da632ba580eec3";
+    hash = "sha256-nw+F0upTetLqib5r5QxmcOauSJccpTydV3soXz9CHLQ=";
+  };
+
+  patches = lib.optionals _60fps [
+    (fetchpatch {
+      name = "60fps_ex.patch";
+      url = "file://${finalAttrs.src}/enhancements/60fps_ex.patch";
+      hash = "sha256-2V7WcZ8zG8Ef0bHmXVz2iaR48XRRDjTvynC4RPxMkcA=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    python3
+    pkg-config
+    hexdump
+  ];
+
+  buildInputs = [
+    audiofile
+    SDL2
+  ];
+
+  enableParallelBuilding = true;
+
+  makeFlags =
+    [
+      "VERSION=${region}"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "OSX_BUILD=1"
+    ];
+
+  preBuild = ''
+    patchShebangs extract_assets.py
+    ln -s ${baseRom} ./baserom.${region}.z64
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp build/${region}_pc/sm64.${region}.f3dex2e $out/bin/sm64ex
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/sm64pc/sm64ex";
+    description = "Super Mario 64 port based off of decompilation";
+    longDescription = ''
+      Note that you must supply a baserom yourself to extract assets from.
+      If you are not using an US baserom, you must overwrite the "region" attribute with either "eu" or "jp".
+      If you would like to use patches sm64ex distributes as makeflags, add them to the "compileFlags" attribute.
+    '';
+    mainProgram = "sm64ex";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ qubitnano ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/games/sm64ex/default.nix b/pkgs/games/sm64ex/default.nix
deleted file mode 100644
index 4ba3f74c50b8..000000000000
--- a/pkgs/games/sm64ex/default.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{
-  callPackage,
-  branch,
-  _60fps ? true,
-}:
-
-{
-  sm64ex = callPackage ./sm64ex.nix { inherit _60fps; };
-}
-.${branch}
diff --git a/pkgs/games/sm64ex/generic.nix b/pkgs/games/sm64ex/generic.nix
deleted file mode 100644
index c7f07cbabfea..000000000000
--- a/pkgs/games/sm64ex/generic.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  pname,
-  version,
-  src,
-  extraNativeBuildInputs ? [ ],
-  extraBuildInputs ? [ ],
-  extraPatches ? [ ],
-  extraMeta ? { },
-  compileFlags ? [ ],
-  postInstall ? "",
-  region ? "us",
-
-  lib,
-  stdenv,
-  python3,
-  pkg-config,
-  audiofile,
-  SDL2,
-  hexdump,
-  sm64baserom,
-}:
-let
-  baseRom = (sm64baserom.override { inherit region; }).romPath;
-in
-stdenv.mkDerivation rec {
-  inherit
-    pname
-    version
-    src
-    postInstall
-    ;
-
-  nativeBuildInputs = [
-    python3
-    pkg-config
-    hexdump
-  ] ++ extraNativeBuildInputs;
-
-  buildInputs = [
-    audiofile
-    SDL2
-  ] ++ extraBuildInputs;
-
-  enableParallelBuilding = true;
-
-  makeFlags =
-    [
-      "VERSION=${region}"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "OSX_BUILD=1"
-    ]
-    ++ compileFlags;
-
-  patches = extraPatches;
-
-  preBuild = ''
-    patchShebangs extract_assets.py
-    ln -s ${baseRom} ./baserom.${region}.z64
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp build/${region}_pc/sm64.${region}.f3dex2e $out/bin/sm64ex
-
-    runHook postInstall
-  '';
-
-  meta =
-    with lib;
-    {
-      longDescription = ''
-        ${extraMeta.description or "Super Mario 64 port based off of decompilation"}
-
-        Note that you must supply a baserom yourself to extract assets from.
-        If you are not using an US baserom, you must overwrite the "region" attribute with either "eu" or "jp".
-        If you would like to use patches sm64ex distributes as makeflags, add them to the "compileFlags" attribute.
-      '';
-      mainProgram = "sm64ex";
-      license = licenses.unfree;
-      maintainers = [ ];
-      platforms = platforms.unix;
-    }
-    // extraMeta;
-}
diff --git a/pkgs/games/sm64ex/sm64ex.nix b/pkgs/games/sm64ex/sm64ex.nix
deleted file mode 100644
index c653b149724f..000000000000
--- a/pkgs/games/sm64ex/sm64ex.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  callPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  lib,
-  _60fps,
-}:
-
-callPackage ./generic.nix rec {
-  pname = "sm64ex";
-  version = "0-unstable-2024-07-04";
-
-  src = fetchFromGitHub {
-    owner = "sm64pc";
-    repo = "sm64ex";
-    rev = "20bb444562aa1dba79cf6adcb5da632ba580eec3";
-    sha256 = "sha256-nw+F0upTetLqib5r5QxmcOauSJccpTydV3soXz9CHLQ=";
-  };
-
-  extraPatches = lib.optionals _60fps [
-    (fetchpatch {
-      name = "60fps_ex.patch";
-      url = "file://${src}/enhancements/60fps_ex.patch";
-      hash = "sha256-2V7WcZ8zG8Ef0bHmXVz2iaR48XRRDjTvynC4RPxMkcA=";
-    })
-  ];
-
-  extraMeta = {
-    homepage = "https://github.com/sm64pc/sm64ex";
-    description = "Super Mario 64 port based off of decompilation";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 002bd843d7bc..0b92cd108dc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16540,10 +16540,6 @@ with pkgs;
 
   qgo = libsForQt5.callPackage ../games/qgo { };
 
-  sm64ex = callPackage ../games/sm64ex {
-    branch = "sm64ex";
-  };
-
   amoeba = callPackage ../games/amoeba { };
   amoeba-data = callPackage ../games/amoeba/data.nix { };
 
