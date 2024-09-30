From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] unblob: init at 25.1.8
Date: Mon, 30 Sep 2024 17:23:39 +0000
Message-ID: <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
In-Reply-To: <345554@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554/commits/0d8676b6a426eba8004309469374897416eb7a05
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves: #217836
---
 pkgs/by-name/un/unblob/package.nix            | 129 ++++++++++++++++++
 .../python-modules/unblob-native/default.nix  |  46 +++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 177 insertions(+)
 create mode 100644 pkgs/by-name/un/unblob/package.nix
 create mode 100644 pkgs/development/python-modules/unblob-native/default.nix

diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
new file mode 100644
index 000000000000..0dc24850b9ae
--- /dev/null
+++ b/pkgs/by-name/un/unblob/package.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  fetchpatch,
+  python3,
+  fetchFromGitHub,
+  gitUpdater,
+  makeWrapper,
+  e2fsprogs,
+  jefferson,
+  lz4,
+  lziprecover,
+  lzop,
+  p7zip,
+  sasquatch,
+  sasquatch-v4be,
+  simg2img,
+  ubi_reader,
+  unar,
+  zstd,
+  versionCheckHook,
+}:
+
+let
+  # These dependencies are only added to PATH
+  runtimeDeps = [
+    e2fsprogs
+    jefferson
+    lziprecover
+    lzop
+    p7zip
+    sasquatch
+    sasquatch-v4be
+    ubi_reader
+    simg2img
+    unar
+    zstd
+    lz4
+  ];
+in
+python3.pkgs.buildPythonApplication rec {
+  pname = "unblob";
+  version = "25.1.8";
+  pyproject = true;
+  disabled = python3.pkgs.pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "onekey-sec";
+    repo = "unblob";
+    tag = version;
+    hash = "sha256-PGpJPAo9q52gQ3EGusYtDA2e0MG5kFClqCYPB2DvuMs=";
+    forceFetchGit = true;
+    fetchLFS = true;
+  };
+
+  strictDeps = true;
+
+  build-system = with python3.pkgs; [ poetry-core ];
+
+  dependencies = with python3.pkgs; [
+    arpy
+    attrs
+    click
+    cryptography
+    dissect-cstruct
+    lark
+    lief.py
+    python3.pkgs.lz4 # shadowed by pkgs.lz4
+    plotext
+    pluggy
+    pyfatfs
+    pyperscan
+    python-magic
+    rarfile
+    rich
+    structlog
+    treelib
+    unblob-native
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  # These are runtime-only CLI dependencies, which are used through
+  # their CLI interface
+  pythonRemoveDeps = [
+    "jefferson"
+    "ubi-reader"
+  ];
+
+  pythonImportsCheck = [ "unblob" ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath runtimeDeps}"
+  ];
+
+  nativeCheckInputs =
+    with python3.pkgs;
+    [
+      pytestCheckHook
+      pytest-cov
+      versionCheckHook
+    ]
+    ++ runtimeDeps;
+
+  versionCheckProgramArg = "--version";
+
+  pytestFlagsArray = [
+    "--no-cov"
+    # `disabledTests` swallows the parameters between square brackets
+    # https://github.com/tytso/e2fsprogs/issues/152
+    "-k 'not test_all_handlers[filesystem.extfs]'"
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { };
+    # helpful to easily add these to a nix-shell environment
+    inherit runtimeDeps;
+  };
+
+  meta = {
+    description = "Extract files from any kind of container formats";
+    homepage = "https://unblob.org";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "unblob";
+    maintainers = with lib.maintainers; [ vlaci ];
+  };
+}
diff --git a/pkgs/development/python-modules/unblob-native/default.nix b/pkgs/development/python-modules/unblob-native/default.nix
new file mode 100644
index 000000000000..df754d7b3888
--- /dev/null
+++ b/pkgs/development/python-modules/unblob-native/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  libiconv,
+}:
+
+buildPythonPackage rec {
+  pname = "unblob-native";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "onekey-sec";
+    repo = "unblob-native";
+    tag = "v${version}";
+    hash = "sha256-jpaBxKuQNfU0I3kCs67mM5dzGURSSHvqymhk43P7xXk=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-K2QTf4OlP4AH2JJiJ6r8PRkInSOQdIBQcSvY5tWr4mw=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    maturinBuildHook
+    cargoSetupHook
+  ];
+
+  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ libiconv ];
+
+  pythonImportsCheck = [ "unblob_native" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Performance sensitive parts of Unblob";
+    homepage = "https://unblob.org";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ vlaci ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 806bcbca373d..87f9120085bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17489,6 +17489,8 @@ self: super: with self; {
 
   unasync = callPackage ../development/python-modules/unasync { };
 
+  unblob-native = callPackage ../development/python-modules/unblob-native { };
+
   uncertainties = callPackage ../development/python-modules/uncertainties { };
 
   uncompyle6 = callPackage ../development/python-modules/uncompyle6 { };
