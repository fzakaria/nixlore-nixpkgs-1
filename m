From: "Mitchell Pleune" <mitchpleune@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: add pyodide
Date: Mon, 03 Mar 2025 15:42:09 +0000
Message-ID: <386756.patch.f8742ed039bf@nixpkgs.nixlore.dev>
In-Reply-To: <386756@nixpkgs.nixlore.dev>
References: <386756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386756/commits/f8742ed039bfa2d58b1939980587ef3674110c6b
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just download the GitHub release, as being a browser JS/WASM package
there is nothing different per system. Perhaps in the future we can
build from source, but this is non-trivial. And, only a specific version
is supported by open-webui.
---
 pkgs/by-name/op/open-webui/package.nix | 16 +++++++++++++++-
 pkgs/by-name/op/open-webui/update.sh   |  5 +++--
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 2bf60ec111a2..cf76a0974036 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   python312,
   nixosTests,
+  fetchurl,
 }:
 let
   pname = "open-webui";
@@ -16,9 +17,17 @@ let
     hash = "sha256-SFw5bCzMSBuzIzZmhA+ylXXkouZ+OSsMBfc7QG7OSLU=";
   };
 
-  frontend = buildNpmPackage {
+  frontend = buildNpmPackage rec {
     inherit pname version src;
 
+    # the backend for run-on-client-browser python execution
+    # must match lock file in open-webui
+    pyodideVersion = "0.27.2";
+    pyodide = fetchurl {
+      hash = "sha256-sZ47IxPiL1e12rmpH3Zv2v6L2+1tz/kIrT4uYbng+Ec=";
+      url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
+    };
+
     npmDepsHash = "sha256-rEV68SizR7NyYsRzlndg/ulvr8BeiDq3MpiBmaCUn2M=";
 
     # Disabling `pyodide:fetch` as it downloads packages during `buildPhase`
@@ -32,6 +41,10 @@ let
     env.ONNXRUNTIME_NODE_INSTALL_CUDA = "skip";
     env.NODE_OPTIONS = "--max-old-space-size=8192";
 
+    preBuild = ''
+      tar xf ${pyodide} -C static/
+    '';
+
     installPhase = ''
       runHook preInstall
 
@@ -167,6 +180,7 @@ python312.pkgs.buildPythonApplication rec {
       inherit (nixosTests) open-webui;
     };
     updateScript = ./update.sh;
+    inherit frontend;
   };
 
   meta = {
diff --git a/pkgs/by-name/op/open-webui/update.sh b/pkgs/by-name/op/open-webui/update.sh
index 51c7871a04c1..540c368119c4 100755
--- a/pkgs/by-name/op/open-webui/update.sh
+++ b/pkgs/by-name/op/open-webui/update.sh
@@ -9,13 +9,14 @@ version="$(curl --silent "https://api.github.com/repos/open-webui/open-webui/rel
 
 update-source-version open-webui "${version:1}" --file="$path"
 
-# Fetch npm deps
+# Fetch npm deps and pyodide
 tmpdir=$(mktemp -d)
 curl -O --output-dir $tmpdir "https://raw.githubusercontent.com/open-webui/open-webui/refs/tags/${version}/package-lock.json"
 curl -O --output-dir $tmpdir "https://raw.githubusercontent.com/open-webui/open-webui/refs/tags/${version}/package.json"
 pushd $tmpdir
 npm_hash=$(prefetch-npm-deps package-lock.json)
 sed -i 's#npmDepsHash = "[^"]*"#npmDepsHash = "'"$npm_hash"'"#' "$path"
+pyodide_version=$(sed -rn 's/^.*pyodide.*\^([0-9.]*)\".*$/\1/p' package.json)
 popd
+update-source-version open-webui.frontend "${pyodide_version}" --file="$path" --version-key=pyodideVersion --source-key=pyodide
 rm -rf $tmpdir
-
