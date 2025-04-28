From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.notebook: cleanup
Date: Mon, 28 Apr 2025 21:42:00 +0000
Message-ID: <402654.patch.4b4b12abdc5d@nixpkgs.nixlore.dev>
In-Reply-To: <402654@nixpkgs.nixlore.dev>
References: <402654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402654/commits/4b4b12abdc5d4966355f3940a92d610432b61317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/notebook/default.nix       | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
index 84720c86da2a..114fb07b7b51 100644
--- a/pkgs/development/python-modules/notebook/default.nix
+++ b/pkgs/development/python-modules/notebook/default.nix
@@ -3,16 +3,24 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # nativeBuildInputs
   nodejs,
   yarn-berry_3,
   distutils,
+
+  # build-system
   hatch-jupyter-builder,
   hatchling,
-  jupyter-server,
   jupyterlab,
+
+  # dependencies
+  jupyter-server,
   jupyterlab-server,
   notebook-shim,
   tornado,
+
+  # tests
   pytest-jupyter,
   pytestCheckHook,
 }:
@@ -31,13 +39,17 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace "timeout = 300" ""
+      --replace-fail "timeout = 300" ""
   '';
 
-  nativeBuildInputs = [
-    nodejs
-    yarn-berry_3.yarnBerryConfigHook
-  ] ++ lib.optional (stdenv.hostPlatform.system == "aarch64-linux") distutils;
+  nativeBuildInputs =
+    [
+      nodejs
+      yarn-berry_3.yarnBerryConfigHook
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      distutils
+    ];
 
   missingHashes = ./missing-hashes.json;
 
