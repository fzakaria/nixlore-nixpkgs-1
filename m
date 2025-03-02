From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rott: move to pkgs/by-name tree
Date: Sun, 02 Mar 2025 20:58:59 +0000
Message-ID: <386473.patch.c8def8c2181f@nixpkgs.nixlore.dev>
In-Reply-To: <386473@nixpkgs.nixlore.dev>
References: <386473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386473/commits/c8def8c2181fe49d78a50547fcbd1ac79aabf1f6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rott/package.nix | 74 ++++++++++++++++++++++++++++++++
 pkgs/games/rott/default.nix      | 74 --------------------------------
 pkgs/top-level/all-packages.nix  |  4 +-
 3 files changed, 75 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/ro/rott/package.nix
 delete mode 100644 pkgs/games/rott/default.nix

diff --git a/pkgs/by-name/ro/rott/package.nix b/pkgs/by-name/ro/rott/package.nix
new file mode 100644
index 000000000000..40ffb1fe3831
--- /dev/null
+++ b/pkgs/by-name/ro/rott/package.nix
@@ -0,0 +1,74 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  writeShellScript,
+  SDL_compat,
+  SDL_mixer,
+  makeDesktopItem,
+  copyDesktopItems,
+  runtimeShell,
+  buildShareware ? false,
+}:
+
+let
+  # Allow the game to be launched from a user's PATH and load the game data from the user's home directory.
+  launcher = writeShellScript "rott" ''
+    set -eEuo pipefail
+    dir=$HOME/.rott/data
+    test -e $dir || mkdir -p $dir
+    cd $dir
+    exec @out@/libexec/rott "$@"
+  '';
+
+in
+stdenv.mkDerivation rec {
+  pname = "rott";
+  version = "1.1.2";
+
+  src = fetchurl {
+    url = "https://icculus.org/rott/releases/${pname}-${version}.tar.gz";
+    sha256 = "1zr7v5dv2iqx40gzxbg8mhac7fxz3kqf28y6ysxv1xhjqgl1c98h";
+  };
+
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  buildInputs = [
+    SDL_compat
+    SDL_mixer
+  ];
+
+  sourceRoot = "rott-${version}/rott";
+
+  makeFlags = [
+    "SHAREWARE=${if buildShareware then "1" else "0"}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 -t $out/libexec rott
+    install -Dm555 ${launcher} $out/bin/${launcher.name}
+    substituteInPlace $out/bin/rott --subst-var out
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "rott";
+      exec = "rott";
+      desktopName = "Rise of the Triad: ${if buildShareware then "The HUNT Begins" else "Dark War"}";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = with lib; {
+    description = "SDL port of Rise of the Triad";
+    mainProgram = "rott";
+    homepage = "https://icculus.org/rott/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ sander ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/games/rott/default.nix b/pkgs/games/rott/default.nix
deleted file mode 100644
index f9d39a527daa..000000000000
--- a/pkgs/games/rott/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  writeShellScript,
-  SDL,
-  SDL_mixer,
-  makeDesktopItem,
-  copyDesktopItems,
-  runtimeShell,
-  buildShareware ? false,
-}:
-
-let
-  # Allow the game to be launched from a user's PATH and load the game data from the user's home directory.
-  launcher = writeShellScript "rott" ''
-    set -eEuo pipefail
-    dir=$HOME/.rott/data
-    test -e $dir || mkdir -p $dir
-    cd $dir
-    exec @out@/libexec/rott "$@"
-  '';
-
-in
-stdenv.mkDerivation rec {
-  pname = "rott";
-  version = "1.1.2";
-
-  src = fetchurl {
-    url = "https://icculus.org/rott/releases/${pname}-${version}.tar.gz";
-    sha256 = "1zr7v5dv2iqx40gzxbg8mhac7fxz3kqf28y6ysxv1xhjqgl1c98h";
-  };
-
-  nativeBuildInputs = [ copyDesktopItems ];
-
-  buildInputs = [
-    SDL
-    SDL_mixer
-  ];
-
-  sourceRoot = "rott-${version}/rott";
-
-  makeFlags = [
-    "SHAREWARE=${if buildShareware then "1" else "0"}"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 -t $out/libexec rott
-    install -Dm555 ${launcher} $out/bin/${launcher.name}
-    substituteInPlace $out/bin/rott --subst-var out
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "rott";
-      exec = "rott";
-      desktopName = "Rise of the Triad: ${if buildShareware then "The HUNT Begins" else "Dark War"}";
-      categories = [ "Game" ];
-    })
-  ];
-
-  meta = with lib; {
-    description = "SDL port of Rise of the Triad";
-    mainProgram = "rott";
-    homepage = "https://icculus.org/rott/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ sander ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c29393bed25..16ad662a8a84 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16412,9 +16412,7 @@ with pkgs;
     ncurses = ncurses5;
   };
 
-  rott = callPackage ../games/rott { SDL = SDL_compat; };
-
-  rott-shareware = rott.override {
+  rott-shareware = callPackage ../by-name/ro/rott/package.nix {
     buildShareware = true;
   };
 
