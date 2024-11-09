From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wipeout-rewrite: Migrate to by-name
Date: Sat, 09 Nov 2024 00:33:28 +0000
Message-ID: <354647.patch.211532d7c9f2@nixpkgs.nixlore.dev>
In-Reply-To: <354647@nixpkgs.nixlore.dev>
References: <354647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354647/commits/211532d7c9f2ae636b0a469f9b9d3016ec88dcaa
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipeout-rewrite/package.nix | 72 +++++++++++++++++++
 pkgs/games/wipeout-rewrite/default.nix      | 77 ---------------------
 pkgs/top-level/all-packages.nix             |  4 --
 3 files changed, 72 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/wi/wipeout-rewrite/package.nix
 delete mode 100644 pkgs/games/wipeout-rewrite/default.nix

diff --git a/pkgs/by-name/wi/wipeout-rewrite/package.nix b/pkgs/by-name/wi/wipeout-rewrite/package.nix
new file mode 100644
index 000000000000..3453e540305c
--- /dev/null
+++ b/pkgs/by-name/wi/wipeout-rewrite/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  makeWrapper,
+  glew,
+  SDL2,
+  writeShellScript,
+}:
+
+let
+  datadir = "\"\${XDG_DATA_HOME:-$HOME/.local/share}\"/wipeout-rewrite";
+  datadirCheck = writeShellScript "wipeout-rewrite-check-datadir.sh" ''
+    datadir=${datadir}
+
+    if [ ! -d "$datadir" ]; then
+      echo "[Wrapper] Creating data directory $datadir"
+      mkdir -p "$datadir"
+    fi
+
+    echo "[Wrapper] Remember to put your game assets into $datadir/wipeout if you haven't done so yet!"
+    echo "[Wrapper] Check https://github.com/phoboslab/wipeout-rewrite#running for the required format."
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wipeout-rewrite";
+  version = "unstable-2023-08-13";
+
+  src = fetchFromGitHub {
+    owner = "phoboslab";
+    repo = "wipeout-rewrite";
+    rev = "7a9f757a79d5c6806252cc1268bda5cdef463e23";
+    hash = "sha256-21IG9mZPGgRhVkT087G+Bz/zLkknkHKGmWjSpcLw8vE=";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    glew
+    SDL2
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 wipegame $out/bin/wipegame
+
+    # I can't get --chdir to not expand the bash variables in datadir at build time (so they point to /homeless-shelter)
+    # or put them inside single quotes (breaking the expansion at runtime)
+    wrapProgram $out/bin/wipegame \
+      --run '${datadirCheck}' \
+      --run 'cd ${datadir}'
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    mainProgram = "wipegame";
+    description = "Re-implementation of the 1995 PSX game wipEout";
+    homepage = "https://github.com/phoboslab/wipeout-rewrite";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/games/wipeout-rewrite/default.nix b/pkgs/games/wipeout-rewrite/default.nix
deleted file mode 100644
index a8244331d361..000000000000
--- a/pkgs/games/wipeout-rewrite/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  makeWrapper,
-  Foundation,
-  glew,
-  SDL2,
-  writeShellScript,
-}:
-
-let
-  datadir = "\"\${XDG_DATA_HOME:-$HOME/.local/share}\"/wipeout-rewrite";
-  datadirCheck = writeShellScript "wipeout-rewrite-check-datadir.sh" ''
-    datadir=${datadir}
-
-    if [ ! -d "$datadir" ]; then
-      echo "[Wrapper] Creating data directory $datadir"
-      mkdir -p "$datadir"
-    fi
-
-    echo "[Wrapper] Remember to put your game assets into $datadir/wipeout if you haven't done so yet!"
-    echo "[Wrapper] Check https://github.com/phoboslab/wipeout-rewrite#running for the required format."
-  '';
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wipeout-rewrite";
-  version = "unstable-2023-08-13";
-
-  src = fetchFromGitHub {
-    owner = "phoboslab";
-    repo = "wipeout-rewrite";
-    rev = "7a9f757a79d5c6806252cc1268bda5cdef463e23";
-    hash = "sha256-21IG9mZPGgRhVkT087G+Bz/zLkknkHKGmWjSpcLw8vE=";
-  };
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  buildInputs =
-    [
-      glew
-      SDL2
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Foundation
-    ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 wipegame $out/bin/wipegame
-
-    # I can't get --chdir to not expand the bash variables in datadir at build time (so they point to /homeless-shelter)
-    # or put them inside single quotes (breaking the expansion at runtime)
-    wrapProgram $out/bin/wipegame \
-      --run '${datadirCheck}' \
-      --run 'cd ${datadir}'
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    mainProgram = "wipegame";
-    description = "Re-implementation of the 1995 PSX game wipEout";
-    homepage = "https://github.com/phoboslab/wipeout-rewrite";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index beb25b36d18a..4d4fb44a17ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16840,10 +16840,6 @@ with pkgs;
 
   pmars-x11 = pmars.override { enableXwinGraphics = true; };
 
-  wipeout-rewrite = callPackage ../games/wipeout-rewrite {
-    inherit (darwin.apple_sdk.frameworks) Foundation;
-  };
-
   ### GAMES/DOOM-PORTS
 
   doomseeker = qt5.callPackage ../games/doom-ports/doomseeker { };
