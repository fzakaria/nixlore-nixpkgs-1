From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ruff: reuse already built ruff binary
Date: Thu, 29 May 2025 15:23:50 +0000
Message-ID: <412112.patch.cf311adc9984@nixpkgs.nixlore.dev>
In-Reply-To: <412112@nixpkgs.nixlore.dev>
References: <412112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412112/commits/cf311adc9984df12064973ddb2ded771731cae5c
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maturin build system cannot see that we already build the ruff binary in nixpkgs.
This leads to the ruff binary being rebuilt and placed inside of the resulting Python package.
Every nixpkgs-review that passes through the `pkgs.ruff` package therefore builds `ruff` 3 times per architecture.
Said binary was never even used due to the patching that already occurs in `find_ruff_bin`.

Especially with how time-consuming release builds can be in Rust, there is no reason to keep this package in this state.

master: `nix-build -A python3Packages.ruff` - `0.44s user 0.28s system 0% cpu 5:09.64 total`
branch: `nix-build -A python3Packages.ruff` - `0.36s user 0.12s system 9% cpu 4.856 total`
---
 .../python-modules/ruff/default.nix           | 46 ++++++++++++-------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/ruff/default.nix b/pkgs/development/python-modules/ruff/default.nix
index 8155727dc221..edd44682d7f7 100644
--- a/pkgs/development/python-modules/ruff/default.nix
+++ b/pkgs/development/python-modules/ruff/default.nix
@@ -1,8 +1,8 @@
 {
   buildPythonPackage,
+  hatchling,
+  lib,
   ruff,
-  rustPlatform,
-  installShellFiles,
 }:
 
 buildPythonPackage {
@@ -10,26 +10,38 @@ buildPythonPackage {
     pname
     version
     src
-    cargoDeps
-    postInstall
     meta
     ;
+  pyproject = true;
 
-  # Do not rely on path lookup at runtime to find the ruff binary
-  postPatch = ''
-    substituteInPlace python/ruff/__main__.py \
-      --replace-fail \
-        'ruff_exe = "ruff" + sysconfig.get_config_var("EXE")' \
-        'return "${placeholder "out"}/bin/ruff"'
-  '';
+  build-system = [ hatchling ];
 
-  pyproject = true;
+  postPatch =
+    # Do not rely on path lookup at runtime to find the ruff binary.
+    # Use the propagated binary instead.
+    ''
+      substituteInPlace python/ruff/__main__.py \
+        --replace-fail \
+          'ruff_exe = "ruff" + sysconfig.get_config_var("EXE")' \
+          'return "${lib.getExe ruff}"'
+    ''
+    # Sidestep the maturin build system in favour of reusing the binary already built by nixpkgs,
+    # to avoid rebuilding the ruff binary for every active python package set.
+    + ''
+      substituteInPlace pyproject.toml \
+        --replace-fail 'requires = ["maturin>=1.0,<2.0"]' 'requires = ["hatchling"]' \
+        --replace-fail 'build-backend = "maturin"' 'build-backend = "hatchling.build"'
 
-  nativeBuildInputs = [
-    installShellFiles
-    rustPlatform.cargoSetupHook
-    rustPlatform.maturinBuildHook
-  ];
+      cat >> pyproject.toml <<EOF
+      [tool.hatch.build]
+      packages = ['python/ruff']
+
+      EOF
+    '';
+
+  postInstall = ''
+    mkdir -p $out/bin && ln -s ${lib.getExe ruff} $out/bin/ruff
+  '';
 
   pythonImportsCheck = [ "ruff" ];
 }
