From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildstream: init at 2.4.1
Date: Mon, 07 Apr 2025 11:09:20 +0000
Message-ID: <396798.patch.d6f8a76212af@nixpkgs.nixlore.dev>
In-Reply-To: <396798@nixpkgs.nixlore.dev>
References: <396798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396798/commits/d6f8a76212af49b30fe3ecc05f9d5f7b5e85441e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 795f16021c135de737825dceebd65cd44a37a7c6)
---
 pkgs/by-name/bu/buildstream/package.nix | 116 ++++++++++++++++++++++++
 1 file changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/bu/buildstream/package.nix

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
new file mode 100644
index 000000000000..21373e5e8914
--- /dev/null
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+
+  # buildInputs
+  buildbox,
+  fuse3,
+  lzip,
+  patch,
+
+  # tests
+  addBinToPathHook,
+  gitMinimal,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "buildstream";
+  version = "2.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "buildstream";
+    tag = version;
+    hash = "sha256-6a0VzYO5yj7EHvAb0xa4xZ0dgBKjFcwKv2F4o93oahY=";
+  };
+
+  build-system = with python3Packages; [
+    cython
+    pdm-pep517
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    dulwich
+    grpcio
+    jinja2
+    markupsafe
+    packaging
+    pluginbase
+    protobuf
+    psutil
+    pyroaring
+    requests
+    ruamel-yaml
+    ruamel-yaml-clib
+    tomlkit
+    ujson
+  ];
+
+  buildInputs = [
+    buildbox
+    fuse3
+    lzip
+    patch
+  ];
+
+  pythonImportsCheck = [ "buildstream" ];
+
+  nativeCheckInputs = [
+    addBinToPathHook
+    buildbox
+    gitMinimal
+    python3Packages.pexpect
+    python3Packages.pyftpdlib
+    python3Packages.pytest-datafiles
+    python3Packages.pytest-env
+    python3Packages.pytest-timeout
+    python3Packages.pytest-xdist
+    python3Packages.pytestCheckHook
+    versionCheckHook
+  ];
+
+  disabledTests = [
+    # ValueError: Unexpected comparison between all and ''
+    "test_help"
+
+    # Error loading project: project.conf [line 37 column 2]: Failed to load source-mirror plugin 'mirror': No package metadata was found for sample-plugins
+    "test_source_mirror_plugin"
+
+    # AssertionError: assert '1a5528cad211...0bbe5ee314c14' == '2ccfee62a657...52dbc47203a88'
+    "test_fixed_cas_import"
+    "test_random_cas_import"
+
+    # Runtime error: The FUSE stager child process unexpectedly died with exit code 2
+    "test_patch_sources_cached_1"
+    "test_patch_sources_cached_2"
+    "test_source_cache_key"
+    "test_custom_transform_source"
+
+    # Blob not found in the local CAS
+    "test_source_pull_partial_fallback_fetch"
+  ];
+
+  disabledTestPaths = [
+    # FileNotFoundError: [Errno 2] No such file or directory: '/build/source/tmp/popen-gw1/test_report_when_cascache_exit0/buildbox-casd'
+    "tests/internals/cascache.py"
+  ];
+
+  versionCheckProgram = "${placeholder "out"}/bin/bst";
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Powerful software integration tool";
+    downloadPage = "https://buildstream.build/install.html";
+    homepage = "https://buildstream.build";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    mainProgram = "bst";
+    maintainers = with lib.maintainers; [ shymega ];
+  };
+}
