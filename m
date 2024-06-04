From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] immich: init at 1.79.1
Date: Tue, 04 Jun 2024 15:49:50 +0000
Message-ID: <317230.patch.26baec43a34d@nixpkgs.nixlore.dev>
In-Reply-To: <317230@nixpkgs.nixlore.dev>
References: <317230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317230/commits/26baec43a34d0f1b585baa30825b7a76a59a4404
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/immich/default.nix  | 214 +++++++++++++++++++++++++++++++
 pkgs/servers/immich/sources.json |  15 +++
 pkgs/servers/immich/update.sh    |  40 ++++++
 pkgs/top-level/all-packages.nix  |  10 +-
 4 files changed, 276 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/servers/immich/default.nix
 create mode 100644 pkgs/servers/immich/sources.json
 create mode 100755 pkgs/servers/immich/update.sh

diff --git a/pkgs/servers/immich/default.nix b/pkgs/servers/immich/default.nix
new file mode 100644
index 000000000000..678c96f01f1d
--- /dev/null
+++ b/pkgs/servers/immich/default.nix
@@ -0,0 +1,214 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, python
+, nodejs
+, nixosTests
+, pkg-config
+, makeWrapper
+, ffmpeg
+, imagemagick
+, libraw
+, vips
+}:
+let
+  buildNpmPackage' = buildNpmPackage.override { inherit nodejs; };
+  sources = lib.importJSON ./sources.json;
+  inherit (sources) version;
+
+  src = fetchFromGitHub {
+    owner = "immich-app";
+    repo = "immich";
+    rev = "v${version}";
+    inherit (sources) hash;
+  };
+
+  cli = buildNpmPackage' {
+    pname = "immich-cli";
+    inherit version;
+    src = "${src}/cli";
+    inherit (sources.components.cli) npmDepsHash;
+
+    nativeBuildInputs = [
+      makeWrapper
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      npm config delete cache
+      npm prune --omit=dev --omit=optional
+
+      mkdir -p $out
+      mv package.json package-lock.json node_modules dist $out/
+
+      makeWrapper ${nodejs}/bin/node $out/bin/cli --add-flags $out/dist/index.js
+
+      runHook postInstall
+    '';
+  };
+
+  web = buildNpmPackage' {
+    pname = "immich-web";
+    inherit version;
+    src = "${src}/web";
+    inherit (sources.components.web) npmDepsHash;
+
+    nativeBuildInputs = [
+      makeWrapper
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      npm config delete cache
+      npm prune --omit=dev --omit=optional
+
+      mkdir -p $out
+      mv package.json package-lock.json node_modules build $out/
+
+      makeWrapper ${nodejs}/bin/node $out/bin/web --add-flags $out/build/index.js
+
+      runHook postInstall
+    '';
+  };
+
+  machine-learning = python.pkgs.buildPythonApplication {
+    pname = "immich-machine-learning";
+    inherit version;
+    src = "${src}/machine-learning";
+    format = "pyproject";
+
+    postPatch = ''
+      rm poetry.lock
+
+      # opencv is named differently, also remove development dependencies not needed at runtime
+      substituteInPlace pyproject.toml \
+        --replace 'opencv-python-headless = "^4.7.0.72"' "" \
+        --replace 'pydantic = "^1.10.8"' ""
+
+      # XXX: Remove these once nix packages reach compatible versions
+      substituteInPlace pyproject.toml \
+        --replace 'pillow = "^9.5.0"' 'pillow = "^10.0.0"'
+
+      # XXX: These can be removed once opencv4 reaches 4.8.0
+      substituteInPlace app/models/facial_recognition.py \
+        --replace ": cv2.Mat" ""
+      substituteInPlace app/test_main.py \
+        --replace ": cv2.Mat" ""
+      substituteInPlace app/main.py \
+        --replace ": cv2.Mat" "" \
+        --replace "-> cv2.Mat" ""
+    '';
+
+    nativeBuildInputs = with python.pkgs; [
+      pythonRelaxDepsHook
+      poetry-core
+      cython
+      makeWrapper
+    ];
+
+    propagatedBuildInputs = with python.pkgs; [
+      aiocache
+      fastapi
+      optimum
+      torchvision
+      rich
+      ftfy
+      open-clip-torch
+      clip-server
+      python-multipart
+      orjson
+      safetensors
+      gunicorn
+      insightface
+      onnxruntime
+      opencv4
+      pillow
+      sentence-transformers
+      torch
+      transformers
+      uvicorn
+    ] ++ python.pkgs.uvicorn.optional-dependencies.standard;
+
+    nativeCheckInputs = with python.pkgs; [
+      pytestCheckHook
+      pytest-asyncio
+      pytest-mock
+    ];
+
+    postInstall = ''
+      mkdir -p $out/share
+      cp log_conf.json $out/share
+      makeWrapper ${python.pkgs.gunicorn}/bin/gunicorn $out/bin/machine-learning \
+        --prefix PYTHONPATH : "$PYTHONPATH" \
+        --add-flags "app.main:app -k uvicorn.workers.UvicornWorker \
+          -w \"\$MACHINE_LEARNING_WORKERS\" \
+          -b \"\$MACHINE_LEARNING_HOST:\$MACHINE_LEARNING_PORT\" \
+          -t \"\$MACHINE_LEARNING_WORKER_TIMEOUT\" \
+          --log-config-json $out/share/log_conf.json"
+    '';
+
+    preCheck = ''
+      export TRANSFORMERS_CACHE=/tmp
+    '';
+
+    passthru = {
+      inherit python;
+    };
+  };
+in
+buildNpmPackage' {
+  pname = "immich";
+  inherit version;
+  src = "${src}/server";
+  inherit (sources.components.server) npmDepsHash;
+
+  nativeBuildInputs = [
+    pkg-config
+    python
+    makeWrapper
+  ];
+
+  buildInputs = [
+    ffmpeg
+    imagemagick
+    libraw
+    vips # Required for sharp
+  ];
+
+  # Required because vips tries to write to the cache dir
+  makeCacheWritable = true;
+  # TODO not working prePatch = ''
+  # TODO not working   export npm_config_libvips_local_prebuilds="/tmp"
+  # TODO not working '';
+
+  installPhase = ''
+    runHook preInstall
+
+    npm config delete cache
+    npm prune --omit=dev --omit=optional
+
+    mkdir -p $out
+    mv package.json package-lock.json node_modules dist $out/
+
+    makeWrapper ${nodejs}/bin/node $out/bin/admin-cli --add-flags $out/dist/main --add-flags cli
+    makeWrapper ${nodejs}/bin/node $out/bin/microservices --add-flags $out/dist/main --add-flags microservices
+    makeWrapper ${nodejs}/bin/node $out/bin/server --add-flags $out/dist/main --add-flags immich
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit cli web machine-learning;
+    updateScript = ./update.sh;
+  };
+
+  meta = with lib; {
+    description = "Self-hosted photo and video backup solution";
+    homepage = "https://immich.app/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ oddlama ];
+    inherit (nodejs.meta) platforms;
+  };
+}
diff --git a/pkgs/servers/immich/sources.json b/pkgs/servers/immich/sources.json
new file mode 100644
index 000000000000..9e035576b7d5
--- /dev/null
+++ b/pkgs/servers/immich/sources.json
@@ -0,0 +1,15 @@
+{
+  "version": "1.79.1",
+  "hash": "sha256-IzBf2K7pAh4oFHtVdFOChKwZ8GjuRLKwzc2pJGmpvOE=",
+  "components": {
+    "cli": {
+      "npmDepsHash": "sha256-jCbJd0fC1sjMRisRMvVK3kLFdRAxkGbIy+3fL5ZRftQ="
+    },
+    "server": {
+      "npmDepsHash": "sha256-5Q5Rn+75aXWtaHUoiHZwnBv+04+Whz1ZFmGNWqtY35g="
+    },
+    "web": {
+      "npmDepsHash": "sha256-160wDIf7VGkLJuf/L/ewgxpW/HvISVdJsOGwuUJelDE="
+    }
+  }
+}
diff --git a/pkgs/servers/immich/update.sh b/pkgs/servers/immich/update.sh
new file mode 100755
index 000000000000..5331bce02618
--- /dev/null
+++ b/pkgs/servers/immich/update.sh
@@ -0,0 +1,40 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq prefetch-npm-deps nix-prefetch-git nix-prefetch-github coreutils
+
+set -euo pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+if [[ -v GITHUB_TOKEN ]]; then
+    TOKEN_ARGS=(--header "Authorization: token $GITHUB_TOKEN")
+fi
+
+old_version=$(jq -r ".version" sources.json || echo -n "0.0.1")
+version=$(curl "${TOKEN_ARGS[@]}" -s "https://api.github.com/repos/immich-app/immich/releases/latest" | jq -r ".tag_name")
+version="${version#v}"
+
+if [[ "$old_version" == "$version" ]]; then
+    echo "Already up to date!"
+    exit 0
+fi
+
+src_hash=$(nix-prefetch-github immich-app immich --rev "v${version}" | jq -r .hash)
+upstream_src="https://raw.githubusercontent.com/immich-app/immich/v$version"
+
+sources_tmp="$(mktemp)"
+cat <<EOF > "$sources_tmp"
+{
+  "version": "$version",
+  "hash": "$src_hash",
+  "components": {}
+}
+EOF
+
+for npm_component in cli server web; do
+    hash=$(prefetch-npm-deps <(curl "${TOKEN_ARGS[@]}" -s "$upstream_src/$npm_component/package-lock.json"))
+    echo "$(jq --arg npm_component "$npm_component" \
+      --arg hash "$hash" \
+      '.components += {($npm_component): {npmDepsHash: $hash}}' \
+      "$sources_tmp")" > "$sources_tmp"
+done
+
+cp "$sources_tmp" sources.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6555e8efe6a6..28c743632d32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1873,9 +1873,7 @@ with pkgs;
 
   hyperpotamus = callPackage ../tools/misc/hyperpotamus { };
 
-  immich-cli = callPackage ../tools/misc/immich-cli { };
-
-  inherit (callPackages ../tools/networking/ivpn/default.nix {}) ivpn ivpn-service;
+  inherit (callPackage ../tools/networking/ivpn/default.nix {}) ivpn ivpn-service;
 
   jobber = callPackage ../tools/system/jobber { };
 
@@ -25619,6 +25617,12 @@ with pkgs;
 
   hyp = callPackage ../servers/http/hyp { };
 
+  immich = callPackage ../servers/immich {
+    nodejs = nodejs_18;
+    python = python311;
+  };
+  immich-cli = immich.cli;
+
   peering-manager = callPackage ../servers/web-apps/peering-manager { };
 
   podgrab = callPackage ../servers/misc/podgrab { };
