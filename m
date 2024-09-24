From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] immich-machine-learning: move from immich.machine-learning
Date: Tue, 24 Sep 2024 15:56:56 +0000
Message-ID: <344237.patch.2b4480d16111@nixpkgs.nixlore.dev>
In-Reply-To: <344237@nixpkgs.nixlore.dev>
References: <344237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344237/commits/2b4480d1611182ff31c0d29fdcd862f1ce417e33
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A top-level attribute makes sure Hydra builds it (though that already
happens on Linux through the NixOS test) and that nixpkgs-review picks
it up.
---
 .../im/immich-machine-learning/package.nix    |  99 +++++++++++++++++
 pkgs/by-name/im/immich/machine-learning.nix   | 100 ------------------
 pkgs/by-name/im/immich/package.nix            |   4 +-
 3 files changed, 101 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/im/immich-machine-learning/package.nix
 delete mode 100644 pkgs/by-name/im/immich/machine-learning.nix

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
new file mode 100644
index 000000000000..b5e15c6d040b
--- /dev/null
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  fetchFromGitHub,
+  immich,
+  python3,
+}:
+let
+  python = python3.override {
+    self = python;
+
+    packageOverrides = self: super: {
+      pydantic = super.pydantic_1;
+
+      versioningit = super.versioningit.overridePythonAttrs (_: {
+        doCheck = false;
+      });
+
+      albumentations = super.albumentations.overridePythonAttrs (_: rec {
+        version = "1.4.3";
+        src = fetchFromGitHub {
+          owner = "albumentations-team";
+          repo = "albumentations";
+          rev = version;
+          hash = "sha256-JIBwjYaUP4Sc1bVM/zlj45cz9OWpb/LOBsIqk1m+sQA=";
+        };
+      });
+    };
+  };
+in
+python.pkgs.buildPythonApplication {
+  pname = "immich-machine-learning";
+  inherit (immich) version;
+  src = "${immich.src}/machine-learning";
+  pyproject = true;
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail 'fastapi-slim' 'fastapi'
+  '';
+
+  pythonRelaxDeps = [ "setuptools" ];
+  pythonRemoveDeps = [ "opencv-python-headless" ];
+
+  build-system = with python.pkgs; [
+    poetry-core
+    cython
+  ];
+
+  dependencies =
+    with python.pkgs;
+    [
+      insightface
+      opencv4
+      pillow
+      fastapi
+      uvicorn
+      aiocache
+      rich
+      ftfy
+      setuptools
+      python-multipart
+      orjson
+      gunicorn
+      huggingface-hub
+      tokenizers
+      pydantic
+    ]
+    ++ uvicorn.optional-dependencies.standard;
+
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p $out/share/immich
+    cp log_conf.json $out/share/immich
+
+    cp -r ann $out/${python.sitePackages}/
+
+    makeWrapper ${lib.getExe python.pkgs.gunicorn} "''${!outputBin}"/bin/machine-learning \
+      --prefix PYTHONPATH : "$out/${python.sitePackages}:$PYTHONPATH" \
+      --set-default MACHINE_LEARNING_WORKERS 1 \
+      --set-default MACHINE_LEARNING_WORKER_TIMEOUT 120 \
+      --set-default MACHINE_LEARNING_CACHE_FOLDER /var/cache/immich \
+      --set-default IMMICH_HOST "[::]" \
+      --set-default IMMICH_PORT 3003 \
+      --add-flags "app.main:app -k app.config.CustomUvicornWorker \
+        -w \"\$MACHINE_LEARNING_WORKERS\" \
+        -b \"\$IMMICH_HOST:\$IMMICH_PORT\" \
+        -t \"\$MACHINE_LEARNING_WORKER_TIMEOUT\"
+        --log-config-json $out/share/immich/log_conf.json"
+  '';
+
+  meta = {
+    description = "Self-hosted photo and video backup solution (machine learning component)";
+    homepage = "https://immich.app/";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ jvanbruegge ];
+    mainProgram = "machine-learning";
+    inherit (immich.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/im/immich/machine-learning.nix b/pkgs/by-name/im/immich/machine-learning.nix
deleted file mode 100644
index 5217518ff17a..000000000000
--- a/pkgs/by-name/im/immich/machine-learning.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  src,
-  fetchFromGitHub,
-  immich,
-  python3,
-}:
-let
-  python = python3.override {
-    self = python;
-
-    packageOverrides = self: super: {
-      pydantic = super.pydantic_1;
-
-      versioningit = super.versioningit.overridePythonAttrs (_: {
-        doCheck = false;
-      });
-
-      albumentations = super.albumentations.overridePythonAttrs (_: rec {
-        version = "1.4.3";
-        src = fetchFromGitHub {
-          owner = "albumentations-team";
-          repo = "albumentations";
-          rev = version;
-          hash = "sha256-JIBwjYaUP4Sc1bVM/zlj45cz9OWpb/LOBsIqk1m+sQA=";
-        };
-      });
-    };
-  };
-in
-python.pkgs.buildPythonApplication {
-  pname = "immich-machine-learning";
-  inherit (immich) version;
-  src = "${src}/machine-learning";
-  pyproject = true;
-
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail 'fastapi-slim' 'fastapi'
-  '';
-
-  pythonRelaxDeps = [ "setuptools" ];
-  pythonRemoveDeps = [ "opencv-python-headless" ];
-
-  build-system = with python.pkgs; [
-    poetry-core
-    cython
-  ];
-
-  dependencies =
-    with python.pkgs;
-    [
-      insightface
-      opencv4
-      pillow
-      fastapi
-      uvicorn
-      aiocache
-      rich
-      ftfy
-      setuptools
-      python-multipart
-      orjson
-      gunicorn
-      huggingface-hub
-      tokenizers
-      pydantic
-    ]
-    ++ uvicorn.optional-dependencies.standard;
-
-  doCheck = false;
-
-  postInstall = ''
-    mkdir -p $out/share/immich
-    cp log_conf.json $out/share/immich
-
-    cp -r ann $out/${python.sitePackages}/
-
-    makeWrapper ${lib.getExe python.pkgs.gunicorn} "''${!outputBin}"/bin/machine-learning \
-      --prefix PYTHONPATH : "$out/${python.sitePackages}:$PYTHONPATH" \
-      --set-default MACHINE_LEARNING_WORKERS 1 \
-      --set-default MACHINE_LEARNING_WORKER_TIMEOUT 120 \
-      --set-default MACHINE_LEARNING_CACHE_FOLDER /var/cache/immich \
-      --set-default IMMICH_HOST "[::]" \
-      --set-default IMMICH_PORT 3003 \
-      --add-flags "app.main:app -k app.config.CustomUvicornWorker \
-        -w \"\$MACHINE_LEARNING_WORKERS\" \
-        -b \"\$IMMICH_HOST:\$IMMICH_PORT\" \
-        -t \"\$MACHINE_LEARNING_WORKER_TIMEOUT\"
-        --log-config-json $out/share/immich/log_conf.json"
-  '';
-
-  meta = {
-    description = "Self-hosted photo and video backup solution (machine learning component)";
-    homepage = "https://immich.app/";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ jvanbruegge ];
-    mainProgram = "machine-learning";
-    inherit (immich.meta) platforms;
-  };
-}
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index ea64fd65945c..fe62f0ddc354 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -8,7 +8,7 @@
   node-gyp,
   runCommand,
   nixosTests,
-  callPackage,
+  immich-machine-learning,
   # build-time deps
   glib,
   pkg-config,
@@ -210,7 +210,7 @@ buildNpmPackage' {
       inherit (nixosTests) immich;
     };
 
-    machine-learning = callPackage ./machine-learning.nix { inherit src; };
+    machine-learning = immich-machine-learning;
 
     inherit
       src
