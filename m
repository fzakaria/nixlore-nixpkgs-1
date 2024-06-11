From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] duckdb: fix cross build
Date: Tue, 11 Jun 2024 09:40:33 +0000
Message-ID: <319030.patch.6c7130a2e767@nixpkgs.nixlore.dev>
In-Reply-To: <319030@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030/commits/6c7130a2e7671b3dbfcbd7a4be62eb4e4e7fe87b
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- only run tests if `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
- Set `DUCKDB_EXPLICIT_PLATFORM` for cross builds to prevent duckdb from
  compiling and running a program to collect system information.
---
 pkgs/by-name/du/duckdb/package.nix | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 274889b73996..5ede4830bc45 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -10,6 +10,20 @@
 , withOdbc ? false
 }:
 
+let
+  canExecute = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  # needs to match source/src/include/duckdb/common/platform.h
+  duckDBPlatform = let
+    os = if stdenv.hostPlatform.parsed.kernel.name == "darwin"
+      then "osx"
+      else stdenv.hostPlatform.parsed.kernel.name;
+    arch = {
+      "aarch64" = "arm64";
+      "x86_64" = "amd64";
+    }.${stdenv.hostPlatform.parsed.cpu.name} or stdenv.hostPlatform.parsed.cpu.name;
+  in
+    "${os}_${arch}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "duckdb";
   version = "1.0.0";
@@ -44,6 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
+  ]
+  ++ lib.optionals (!canExecute) [
+    "-DDUCKDB_EXPLICIT_PLATFORM=${duckDBPlatform}"
   ];
 
   preConfigure = ''
@@ -53,7 +70,14 @@ stdenv.mkDerivation (finalAttrs: {
     cmakeFlagsArray+=( "-DOVERRIDE_GIT_DESCRIBE=v${finalAttrs.version}-0-g$(< .git/HEAD)" )
   '';
 
-  doInstallCheck = true;
+  postBuild = ''
+    if [[ $(< duckdb_platform_out) != "${duckDBPlatform}" ]]; then
+      echo "error: $(< duckdb_platform_out) != ${duckDBPlatform}" >&2
+      exit 1
+    fi
+  '';
+
+  doInstallCheck = canExecute;
 
   installCheckPhase =
     let
