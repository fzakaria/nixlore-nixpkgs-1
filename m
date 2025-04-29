From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python312Packages.notebook: build from source"
Date: Tue, 29 Apr 2025 12:04:09 +0000
Message-ID: <402803.patch.7541bf173ed9@nixpkgs.nixlore.dev>
In-Reply-To: <402803@nixpkgs.nixlore.dev>
References: <402803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402803/commits/7541bf173ed950643d64562b3c20c87b35728a9c
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6de1a44bd29aaba5ce975c8ac1efcade3e99ebc3.

It breaks the aarch64-linux build, as reported in
https://github.com/NixOS/nixpkgs/pull/402327#issuecomment-2837710947.
---
 .../python-modules/notebook/default.nix       | 24 ++++---------------
 .../notebook/missing-hashes.json              | 12 ----------
 2 files changed, 4 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/notebook/missing-hashes.json

diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
index 46143c1f8ce5..8fa6afd499e2 100644
--- a/pkgs/development/python-modules/notebook/default.nix
+++ b/pkgs/development/python-modules/notebook/default.nix
@@ -1,9 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  nodejs,
-  yarn-berry_3,
+  fetchPypi,
   hatch-jupyter-builder,
   hatchling,
   jupyter-server,
@@ -20,11 +18,9 @@ buildPythonPackage rec {
   version = "7.4.1";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "jupyter";
-    repo = "notebook";
-    tag = "v${version}";
-    hash = "sha256-Xz9EZgYNJjWsN7tcTmwXLwH9VW7GnI0P/oNT0IFpkoE=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-lolJYrIwAT6gwKRm5OZCxarOJbqMhmhhdbaZkO9ij/k=";
   };
 
   postPatch = ''
@@ -32,18 +28,6 @@ buildPythonPackage rec {
       --replace "timeout = 300" ""
   '';
 
-  nativeBuildInputs = [
-    nodejs
-    yarn-berry_3.yarnBerryConfigHook
-  ];
-
-  missingHashes = ./missing-hashes.json;
-
-  offlineCache = yarn-berry_3.fetchYarnBerryDeps {
-    inherit src missingHashes;
-    hash = "sha256-IFLAwEFsI/GL26XAfiLDyW1mG72gcN2TH651x8Nbrtw=";
-  };
-
   build-system = [
     hatch-jupyter-builder
     hatchling
diff --git a/pkgs/development/python-modules/notebook/missing-hashes.json b/pkgs/development/python-modules/notebook/missing-hashes.json
deleted file mode 100644
index 363e4c54d983..000000000000
--- a/pkgs/development/python-modules/notebook/missing-hashes.json
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  "@nx/nx-darwin-arm64@npm:16.10.0": "aabcc8499602b98c9fc3b768fe46dfd4e1b818caa84b740bd4f73a2e4528c719b979ecb1c10a0d793a1fead83073a08bc86417588046aa3e587e80af880bffd3",
-  "@nx/nx-darwin-x64@npm:16.10.0": "9dd20f45f646d05306f23f5abb7ade69dcb962e23a013101e93365847722079656d30a19c735fdcfa5c4e0fdf08691f9d621073c58aef2861c26741ff4638375",
-  "@nx/nx-freebsd-x64@npm:16.10.0": "35b93aabe3b3274d53157a6fc10fec7e341e75e6818e96cfbc89c3d5b955d225ca80a173630b6aa43c448c6b53b23f06a2699a25c0c8bc71396ee20a023d035f",
-  "@nx/nx-linux-arm-gnueabihf@npm:16.10.0": "697b9fa4c70f84d3ea8fe32d47635864f2e40b0ceeb1484126598c61851a2ec34b56bb3eeb9654c37d9b14e81ce85a36ac38946b4b90ca403c57fe448be51ccb",
-  "@nx/nx-linux-arm64-gnu@npm:16.10.0": "001e71fedfc763a4dedd6c5901b66a4a790d388673fb74675235e19bb8fe031ff3755568ed867513dd003f873901fabda31a7d5628b39095535cb9f6d1dc7191",
-  "@nx/nx-linux-arm64-musl@npm:16.10.0": "58e3b71571bdadd2b0ddd24ea6e30cd795e706ada69f685403412c518fba1a2011ac8c2ac46145eab14649aa5a78e0cedcdb4d327ccb3b6ec12e055171f3840b",
-  "@nx/nx-linux-x64-gnu@npm:16.10.0": "97729a7efb27301a67ebf34739784114528ddb54047e63ca110a985eaa0763c5b1ea7c623ead1a2266d07107951be81e82ffa0a30e6e4d97506659303f2c8c78",
-  "@nx/nx-linux-x64-musl@npm:16.10.0": "442bdbd5e61324a850e4e7bd6f54204108580299d3c7c4ebcec324da9a63e23f48d797a87593400fc32af78a3a03a3c104bfb360f107fe732e6a6c289863853a",
-  "@nx/nx-win32-arm64-msvc@npm:16.10.0": "b5c74184ebfc70294e85f8e309f81c3d40b5cf99068891e613f3bef5ddb946bef7c9942d9e6c7688e22006d45d786342359af3b4fc87aadf369afcda55c73187",
-  "@nx/nx-win32-x64-msvc@npm:16.10.0": "c5b174ebd7a5916246088e17d3761804b88f010b6b3f930034fa49af00da33b6d1352728c733024f736e4c2287def75bafdc3d60d8738bd24b67e9a4f11763f8"
-}
