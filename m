From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qt5.qtbase: ignore hook propagated from buildPlatform by comparing stdenvs
Date: Thu, 02 Nov 2023 07:33:15 +0000
Message-ID: <264964.patch.6399762ab870@nixpkgs.nixlore.dev>
In-Reply-To: <264964@nixpkgs.nixlore.dev>
References: <264964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264964/commits/6399762ab870fa03a43a36d5ac55d9b560136f18
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main headache with cross-compiling QT is that our QT derivations
go bananas with propagatedInputs.  Unfortunately this means that
both buildPackages.qtbase and hostPackages.qtbase get propagated
into the dependencies of every cross-compiled builds, which triggers
the hook check.

Previously in https://github.com/NixOS/nixpkgs/pull/227900 I simply
disabled the check outright for cross-compiled builds.  This is a
more refined solution, where we skip the hook if it propagates
across a platform change.
---
 .../libraries/qt-5/hooks/qtbase-setup-hook.sh          | 10 ++++++++++
 pkgs/development/libraries/qt-5/modules/qtbase.nix     |  1 +
 2 files changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 1b57d676e1fc..ccd7592dfd37 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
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
     if [[ "$__nix_qtbase" != "@dev@" ]]; then
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 67e9bd5440d1..eea9b73725eb 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -391,6 +391,7 @@ stdenv.mkDerivation (finalAttrs: ({
   dontStrip = debugSymbols;
 
   setupHook = ../hooks/qtbase-setup-hook.sh;
+  env.qtbase_stdenv = stdenv.outPath;
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
