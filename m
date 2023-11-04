From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtbase: ignore hook propagated from buildPlatform
Date: Sat, 04 Nov 2023 21:28:34 +0000
Message-ID: <265525.patch.643ef9e38eeb@nixpkgs.nixlore.dev>
In-Reply-To: <265525@nixpkgs.nixlore.dev>
References: <265525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265525/commits/643ef9e38eeb58c6d1da80c8a435cf5eec8fc64a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same change as

- https://github.com/NixOS/nixpkgs/pull/264964

but for qt6 instead of qt5.
---
 .../libraries/qt-6/hooks/qtbase-setup-hook.sh          | 10 ++++++++++
 pkgs/development/libraries/qt-6/modules/qtbase.nix     |  6 ++++++
 2 files changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index 9bc68e6cd3d6..9f1bba4e63d2 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -1,3 +1,13 @@
+if [[ "x$stdenv" != "x@qtbase_stdenv@" ]]; then
+  echo "skipping qtbase-setup-hook.sh because of mismatch:"
+  echo "  stdenv of current derivation: $stdenv"
+  echo "  stdenv of qtbase.dev dependency: @qtbase_stdenv@"
+  echo "    qtbase = @dev@"
+  return
+fi
+
+echo "running qtbase-setup-hook.sh with hostOffset=$hostOffset targetOffset=$targetOffset: @out@"
+
 if [[ -n "${__nix_qtbase-}" ]]; then
     # Throw an error if a different version of Qt was already set up.
     if [[ "$__nix_qtbase" != "@out@" ]]; then
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index c0a20503e64c..912d8ff53116 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -201,6 +201,12 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  env = lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
+    QT_HOST_PATH = "${pkgsBuildHost.qt6Packages.qtbase}";
+  } // {
+    qtbase_stdenv = stdenv.outPath;
+  };
+
   inherit patches;
 
   # https://bugreports.qt.io/browse/QTBUG-97568
