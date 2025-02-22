From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] localstack: promote to top-level attribute
Date: Sat, 22 Feb 2025 05:32:16 +0000
Message-ID: <384156.patch.5bdd046b8058@nixpkgs.nixlore.dev>
In-Reply-To: <384156@nixpkgs.nixlore.dev>
References: <384156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384156/commits/5bdd046b805877f24bde2b94f8c59cf7f8135104
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a CLI
---
 pkgs/by-name/lo/localstack/package.nix        | 75 ++++++++++++++++
 .../localstack-client/default.nix             |  6 +-
 .../python-modules/localstack-ext/default.nix |  6 +-
 .../python-modules/localstack/default.nix     | 86 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 7 files changed, 82 insertions(+), 96 deletions(-)
 create mode 100644 pkgs/by-name/lo/localstack/package.nix
 delete mode 100644 pkgs/development/python-modules/localstack/default.nix

diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
new file mode 100644
index 000000000000..f334bb2cc9d8
--- /dev/null
+++ b/pkgs/by-name/lo/localstack/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "localstack";
+  version = "4.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "localstack";
+    repo = "localstack";
+    tag = "v${version}";
+    hash = "sha256-BsmXhTJVvRKEubDQwehsrY2jRSfvDBSH5S35CNg8vrQ=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    apispec
+    boto3
+    build
+    cachetools
+    click
+    cryptography
+    localstack-client
+    localstack-ext
+    plux
+    psutil
+    python-dotenv
+    pyyaml
+    packaging
+    requests
+    rich
+    semver
+    tailer
+  ];
+
+  pythonRelaxDeps = [
+    "dill"
+  ];
+
+  pythonImportsCheck = [ "localstack" ];
+
+  # Test suite requires boto, which has been removed from nixpkgs
+  # Just do minimal test, buildPythonPackage maps checkPhase
+  # to installCheckPhase, so we can test that entrypoint point works.
+  checkPhase = ''
+    runHook preCheck
+
+    export HOME=$(mktemp -d)
+    $out/bin/localstack --version
+
+    runHook postCheck
+  '';
+
+  # Propagating dependencies leaks them through $PYTHONPATH which causes issues
+  # when used in nix-shell.
+  postFixup = ''
+    rm $out/nix-support/propagated-build-inputs
+  '';
+
+  meta = with lib; {
+    description = "Fully functional local Cloud stack";
+    homepage = "https://github.com/localstack/localstack";
+    license = licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "localstack";
+  };
+}
diff --git a/pkgs/development/python-modules/localstack-client/default.nix b/pkgs/development/python-modules/localstack-client/default.nix
index 638f4328abf4..3c708507bf53 100644
--- a/pkgs/development/python-modules/localstack-client/default.nix
+++ b/pkgs/development/python-modules/localstack-client/default.nix
@@ -5,8 +5,8 @@
   boto3,
   pytestCheckHook,
 
-  # downstream dependencies
-  localstack,
+  # use for promoted localstack
+  pkgs,
 }:
 
 buildPythonPackage rec {
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   passthru.tests = {
-    inherit localstack;
+    inherit (pkgs) localstack;
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix
index e7989ddfd1df..91a9c613925a 100644
--- a/pkgs/development/python-modules/localstack-ext/default.nix
+++ b/pkgs/development/python-modules/localstack-ext/default.nix
@@ -15,8 +15,8 @@
   python-dateutil,
   tabulate,
 
-  # Sensitive downstream dependencies
-  localstack,
+  # use for testing promoted localstack
+  pkgs,
 }:
 
 buildPythonPackage rec {
@@ -60,7 +60,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   passthru.tests = {
-    inherit localstack;
+    inherit (pkgs) localstack;
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/localstack/default.nix b/pkgs/development/python-modules/localstack/default.nix
deleted file mode 100644
index a2f8e39b8531..000000000000
--- a/pkgs/development/python-modules/localstack/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  apispec,
-  boto3,
-  build,
-  cachetools,
-  click,
-  cryptography,
-  localstack-client,
-  localstack-ext,
-  plux,
-  psutil,
-  python-dotenv,
-  pyyaml,
-  packaging,
-  requests,
-  rich,
-  semver,
-  setuptools,
-  setuptools-scm,
-  tailer,
-}:
-
-buildPythonPackage rec {
-  pname = "localstack";
-  version = "4.0.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "localstack";
-    repo = "localstack";
-    tag = "v${version}";
-    hash = "sha256-BsmXhTJVvRKEubDQwehsrY2jRSfvDBSH5S35CNg8vrQ=";
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    apispec
-    boto3
-    build
-    cachetools
-    click
-    cryptography
-    localstack-client
-    localstack-ext
-    plux
-    psutil
-    python-dotenv
-    pyyaml
-    packaging
-    requests
-    rich
-    semver
-    tailer
-  ];
-
-  pythonRelaxDeps = [ "dill" ];
-
-  pythonImportsCheck = [ "localstack" ];
-
-  # Test suite requires boto, which has been removed from nixpkgs
-  # Just do minimal test, buildPythonPackage maps checkPhase
-  # to installCheckPhase, so we can test that entrypoint point works.
-  checkPhase = ''
-    runHook preCheck
-
-    export HOME=$(mktemp -d)
-    $out/bin/localstack --version
-
-    runHook postCheck
-  '';
-
-  meta = with lib; {
-    description = "Fully functional local Cloud stack";
-    homepage = "https://github.com/localstack/localstack";
-    license = licenses.asl20;
-    maintainers = [ ];
-    mainProgram = "localstack";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e289c52ded44..aa0d6127305f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4137,8 +4137,6 @@ with pkgs;
 
   liquidctl = with python3Packages; toPythonApplication liquidctl;
 
-  localstack = with python3Packages; toPythonApplication localstack;
-
   xz = callPackage ../tools/compression/xz { };
 
   lzwolf = callPackage ../games/lzwolf { SDL2_mixer = SDL2_mixer_2_0; };
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 95a0398eed80..61e98d425dd6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -354,6 +354,7 @@ mapAliases ({
   livestreamer = throw "'livestreamer' has been removed, as it unmaintained. A currently maintained fork is 'streamlink'."; # added 2023-11-14
   livestreamer-curses = throw "'livestreamer-curses' has been removed as it, and livestreamer itself are unmaintained."; # added 2023-11-14
   lmcloud = pylamarzocco; # added 2024-11-26
+  localstack = throw "localstack was promoted to a top-level attribute"; # added 2025-02-21
   logilab_astng = throw "logilab-astng has not been released since 2013 and is unmaintained"; # added 2022-11-29
   logilab_common = logilab-common; # added 2022-11-21
   loo-py = loopy; # added 2022-05-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c30a1d273f9..ac22f7007597 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7736,8 +7736,6 @@ self: super: with self; {
 
   localimport = callPackage ../development/python-modules/localimport { };
 
-  localstack = callPackage ../development/python-modules/localstack { };
-
   localstack-client = callPackage ../development/python-modules/localstack-client { };
 
   localstack-ext = callPackage ../development/python-modules/localstack-ext { };
