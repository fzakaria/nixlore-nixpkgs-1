From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robotframework-browser: init at 19.6.2
Date: Tue, 15 Jul 2025 16:59:30 +0000
Message-ID: <425503.patch.3dbd22798422@nixpkgs.nixlore.dev>
In-Reply-To: <425503@nixpkgs.nixlore.dev>
References: <425503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425503/commits/3dbd227984222a7bbf1f4bdc959b06f949fc778c
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-tools/package.nix        |  11 ++
 .../robotframework-browser/default.nix        | 123 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 136 insertions(+)
 create mode 100644 pkgs/development/python-modules/robotframework-browser/default.nix

diff --git a/pkgs/by-name/gr/grpc-tools/package.nix b/pkgs/by-name/gr/grpc-tools/package.nix
index 5bf09b7f0b94..221727e5296a 100644
--- a/pkgs/by-name/gr/grpc-tools/package.nix
+++ b/pkgs/by-name/gr/grpc-tools/package.nix
@@ -25,6 +25,17 @@ stdenv.mkDerivation rec {
   installPhase = ''
     install -Dm755 -t $out/bin grpc_node_plugin
     install -Dm755 -t $out/bin deps/protobuf/protoc
+    # The node script creates two additional binaries that just forward their inputs to the above programs,
+    # but it seems unnecessary to install node etc just for this. So let's fake it using regular bash.
+    # https://github.com/grpc/grpc-node/blob/179dbfaeccc19bce786788a6b8e986990ab51329/packages/grpc-tools/package.json#L19-L21
+    cat >$out/bin/grpc_tools_node_protoc <<EOL
+    #/usr/bin/env bash
+    $out/bin/protoc --plugin=protoc-gen-grpc=$out/bin/grpc_node_plugin "\$@"
+    EOL
+    chmod +x $out/bin/grpc_tools_node_protoc
+    # grpc_tools_node_protoc_plugin seems to literally be the same as grpc_node_plugin
+    # except with a node wrapper
+    ln -s $out/bin/grpc_node_plugin $out/bin/grpc_tools_node_protoc_plugin
   '';
 
   passthru.updateScript = gitUpdater {
diff --git a/pkgs/development/python-modules/robotframework-browser/default.nix b/pkgs/development/python-modules/robotframework-browser/default.nix
new file mode 100644
index 000000000000..f4edc89e34a9
--- /dev/null
+++ b/pkgs/development/python-modules/robotframework-browser/default.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+  setuptools,
+  robotframework,
+  robotframework-pythonlibcore,
+  robotframework-assertion-engine,
+  grpcio,
+  overrides,
+  click,
+  seedir,
+  wrapt,
+  npmHooks,
+  nodejs,
+  fetchNpmDeps,
+  node-pre-gyp,
+  grpc-tools,
+  grpcio-tools, # needed to generate --grpc_python_out + imported
+  # For inv build
+  invoke, # cmake-like for python
+  mypy-protobuf,
+  robotstatuschecker,
+  pytest,
+  beautifulsoup4,
+  # To provide the binaries to the browsers + maintain the same version between playwright node
+  # and playwright browsers
+  playwright-driver,
+}:
+buildPythonPackage rec {
+  pname = "robotframework-browser";
+  version = "19.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MarketSquare";
+    repo = "robotframework-browser";
+    tag = "v${version}";
+    hash = "sha256-tSHaaSPiyjaw8OvlYyAT7VFcH/ymMRoNQzjZJIE2WU4=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit src;
+    hash = "sha256-zwEheWpvrKQZYqSarKuBvW/YGhayqs9oMU16bqK7Z/A=";
+  };
+
+  nativeBuildInputs = [
+    npmHooks.npmConfigHook
+    nodejs
+    node-pre-gyp
+    # For inv build. Maybe not really needed for build only
+    invoke # cmake-like for python
+    grpcio-tools # needed to generate --grpc_python_out
+    grpc-tools # same for -m grpc_tools.protoc
+    mypy-protobuf
+    robotstatuschecker
+    pytest
+    beautifulsoup4
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    robotframework
+    robotframework-pythonlibcore
+    robotframework-assertion-engine
+    grpcio
+    overrides
+    click
+    seedir
+    wrapt
+  ];
+
+  # We fake a run of rfbrowser init
+  # + grpc_tools_node_protoc already includes the plugin and is not runnable via npm
+  # since nix directly builds it from C++ sources to avoid to use pre-build binaries
+  # downloaded by npm
+  patchPhase = ''
+    runHook prePatch
+    substituteInPlace ./Browser/playwright.py \
+      --replace-fail '(installation_dir / "node_modules").is_dir()' 'True'
+    substituteInPlace ./tasks.py \
+      --replace-fail 'c.run("pip install -U pip")' 'return' \
+      --replace-fail 'npm run grpc_tools_node_protoc' 'grpc_tools_node_protoc' \
+      --replace-fail ' -- ' ' '
+    substituteInPlace ./package.json \
+      --replace-fail '"grpc-tools": "^1.13.0",' ' '
+    sed -i '/--plugin=protoc-gen-grpc/d' ./tasks.py
+    runHook postPatch
+  '';
+
+  preBuild = ''
+    inv build -d -e
+  '';
+
+  # - We first maintain the same version for playwright node and playwright binaries since playwright node
+  #   hardcode the browser version. See https://discourse.nixos.org/t/replace-npm-deps-with-nix-deps/66394/3
+  # - Then, makeWrapperArgs can't be used (not a script here but a library) so we manually set PLAYWRIGHT_BROWSERS_PATH
+  # to forward the path to browser binaries
+  postInstall = ''
+    rm -rf node_modules/playwright
+    ln -s ${playwright-driver} node_modules/playwright
+    cp -r node_modules $out/lib
+    cat >> $out/lib/python3.13/site-packages/Browser/__init__.py <<EOF
+    import os
+    if not "PLAYWRIGHT_BROWSERS_PATH" in os.environ:
+        os.environ["PLAYWRIGHT_BROWSERS_PATH"] = "${playwright-driver.browsers}"
+    if not "PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS" in os.environ:
+        os.environ["PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS"] = "true"
+    EOF
+  '';
+
+  meta = {
+    description = "Robot Framework Browser library powered by Playwright";
+    homepage = "https://robotframework-browser.org/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tobiasBora ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e8222bd01e8..4025aabcfd88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15745,6 +15745,8 @@ self: super: with self; {
     callPackage ../development/python-modules/robotframework-assertion-engine
       { };
 
+  robotframework-browser = callPackage ../development/python-modules/robotframework-browser { };
+
   robotframework-databaselibrary =
     callPackage ../development/python-modules/robotframework-databaselibrary
       { };
