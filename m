From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] pulumi: 3.122.0 -> 3.152.0
Date: Sun, 16 Feb 2025 15:44:21 +0000
Message-ID: <382594.patch.421c26da8cdf@nixpkgs.nixlore.dev>
In-Reply-To: <382594@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594/commits/421c26da8cdf5c9d6135e88d7fd8105b9a30b1c8
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/package.nix            | 161 ++++++++----------
 .../python-modules/pulumi/default.nix         | 107 +++++++-----
 .../pulumi-packages/pulumi-language-go.nix    |   2 +-
 .../pulumi-language-nodejs.nix                |   5 +-
 .../pulumi-language-python.nix                |   3 +-
 pkgs/top-level/python-packages.nix            |   2 +-
 6 files changed, 147 insertions(+), 133 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index 18ed550fca93..ace63027c10e 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -1,128 +1,106 @@
 {
   lib,
   stdenv,
-  buildGo122Module,
-  coreutils,
+  buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
   git,
   # passthru
   runCommand,
   makeWrapper,
+  testers,
   pulumi,
   pulumiPackages,
 }:
-
-# Using go 1.22 as pulumi 3.122.0 will not build with 1.23.
-# Issue: https://github.com/NixOS/nixpkgs/issues/351955
-# Upgrading pulumi version should fix it, but requires more involved changes, so
-# this is a temporary workaround.
-# Upgrade: https://github.com/NixOS/nixpkgs/pull/352221
-buildGo122Module rec {
+buildGoModule rec {
   pname = "pulumi";
-  version = "3.122.0";
+  version = "3.152.0";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-5KHptoQliqPtJ6J5u23ZgRZOdO77BJhZbdc3Cty9Myk=";
+    owner = "pulumi";
+    repo = "pulumi";
+    tag = "v${version}";
+    hash = "sha256-/cRWj7y6d5sNQRUXg9l7eDAOkUqNGXTzgpWDQdPP8zw=";
     # Some tests rely on checkout directory name
     name = "pulumi";
   };
 
-  vendorHash = "sha256-1UyYbmNNHlAeaW6M6AkaQ5Hs25ziHenSs4QjlnUQGjs=";
-
-  patches = [
-    # Fix a test failure, can be dropped in next release (3.100.0)
-    (fetchpatch {
-      url = "https://github.com/pulumi/pulumi/commit/6dba7192d134d3b6f7e26dee9205711ccc736fa7.patch";
-      hash = "sha256-QRN6XnIR2rrqJ4UFYNt/YmIlokTSkGUvnBO/Q9UN8X8=";
-      stripLen = 1;
-    })
-  ];
+  vendorHash = "sha256-JhIyivD+YpUUr9T8roNpINb3Tx8ZElHa+BrpJkyFx60=";
 
   sourceRoot = "${src.name}/pkg";
 
   nativeBuildInputs = [ installShellFiles ];
 
-  # Bundle release metadata
+  nativeCheckInputs = [ git ];
+
+  # https://github.com/pulumi/pulumi/blob/3ec1aa75d5bf7103b283f46297321a9a4b1a8a33/.goreleaser.yml#L20-L26
+  tags = [ "osusergo" ];
   ldflags = [
-    # Omit the symbol table and debug information.
     "-s"
-    # Omit the DWARF symbol table.
     "-w"
-  ] ++ importpathFlags;
-
-  importpathFlags = [
-    "-X github.com/pulumi/pulumi/pkg/v3/version.Version=v${version}"
+    "-X=github.com/pulumi/pulumi/sdk/v3/go/common/version.Version=v${version}"
   ];
 
-  nativeCheckInputs = [
-    git
+  excludedPackages = [
+    "util/generate"
+    "codegen/gen_program_test"
   ];
 
-  preCheck =
-    ''
-      # The tests require `version.Version` to be unset
-      ldflags=''${ldflags//"$importpathFlags"/}
-
-      # Create some placeholders for plugins used in tests. Otherwise, Pulumi
-      # tries to donwload them and fails, resulting in really long test runs
-      dummyPluginPath=$(mktemp -d)
-      for name in pulumi-{resource-pkg{A,B},-pkgB}; do
-        ln -s ${coreutils}/bin/true "$dummyPluginPath/$name"
-      done
-
-      export PATH=$dummyPluginPath''${PATH:+:}$PATH
-
-      # Code generation tests also download dependencies from network
-      rm codegen/{docs,dotnet,go,nodejs,python,schema}/*_test.go
-      rm -R codegen/{dotnet,go,nodejs,python}/gen_program_test
-
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      export PULUMI_HOME=$(mktemp -d)
-    '';
-
-  checkFlags =
-    let
-      disabledTests = [
-        # Flaky test
-        "TestPendingDeleteOrder"
+  # Required for user.Current implementation with osusergo on Darwin.
+  preCheck = ''
+    export HOME=$TMPDIR USER=nixbld
+  '';
+
+  checkFlags = [
+    # The tests require `version.Version` (i.e. ldflags) to be unset.
+    "-ldflags="
+    # Skip tests that fail in Nix sandbox.
+    "-skip=^${
+      lib.concatStringsSep "$|^" [
+        # Seems to require TTY.
+        "TestProgressEvents"
+
+        # Tries to clone repo: https://github.com/pulumi/test-repo.git
+        "TestValidateRelativeDirectory"
+        "TestRepoLookup"
+        "TestDSConfigureGit"
+
         # Tries to clone repo: github.com/pulumi/templates.git
         "TestGenerateOnlyProjectCheck"
-        # Following tests give this error, not quite sure why:
-        #     Error Trace:    /build/pulumi/pkg/engine/lifecycletest/update_plan_test.go:273
-        # Error:          Received unexpected error:
-        #                 Unexpected diag message: <{%reset%}>using pulumi-resource-pkgA from $PATH at /build/tmp.bS8caxmTx7/pulumi-resource-pkgA<{%reset%}>
-        # Test:           TestUnplannedDelete
-        "TestExpectedDelete"
-        "TestPlannedInputOutputDifferences"
-        "TestPlannedUpdateChangedStack"
-        "TestExpectedCreate"
-        "TestUnplannedDelete"
-        # Following test gives this  error, not sure why:
-        # --- Expected
-        # +++ Actual
-        # @@ -1 +1 @@
-        # -gcp
-        # +aws
-        "TestPluginMapper_MappedNamesDifferFromPulumiName"
-        "TestProtect"
-      ];
-    in
-    [ "-skip=^${lib.concatStringsSep "$|^" disabledTests}$" ];
+        "TestPulumiNewSetsTemplateTag"
+        "TestPulumiPromptRuntimeOptions"
+
+        # Connects to https://pulumi-testing.vault.azure.net/…
+        "TestAzureCloudManager"
+        "TestAzureKeyEditProjectStack"
+        "TestAzureKeyVaultAutoFix15329"
+        "TestAzureKeyVaultExistingKey"
+        "TestAzureKeyVaultExistingKeyState"
+        "TestAzureKeyVaultExistingState"
+
+        # Requires pulumi-yaml
+        "TestProjectNameDefaults"
+        "TestProjectNameOverrides"
+
+        # Downloads pulumi-resource-random from Pulumi plugin registry.
+        "TestPluginInstallCancellation"
+
+        # Requires language-specific tooling and/or Internet access.
+        "TestGenerateProgram"
+        "TestGenerateProgramVersionSelection"
+        "TestGeneratePackage"
+        "TestGeneratePackageOne"
+        "TestGeneratePackageThree"
+        "TestGeneratePackageTwo"
+        "TestParseAndRenderDocs"
+        "TestImportResourceRef"
+      ]
+    }$"
+  ];
 
   # Allow tests that bind or connect to localhost on macOS.
   __darwinAllowLocalNetworking = true;
 
-  doInstallCheck = true;
-  installCheckPhase = ''
-    PULUMI_SKIP_UPDATE_CHECK=1 $out/bin/pulumi version | grep v${version} > /dev/null
-  '';
-
   postInstall = ''
     installShellCompletion --cmd pulumi \
       --bash <($out/bin/pulumi gen-completion bash) \
@@ -144,6 +122,13 @@ buildGo122Module rec {
             --suffix PATH : ${lib.makeBinPath (f pulumiPackages)} \
             --set LD_LIBRARY_PATH "${lib.getLib stdenv.cc.cc}/lib"
         '';
+    tests = {
+      version = testers.testVersion {
+        package = pulumi;
+        version = "v${version}";
+        command = "PULUMI_SKIP_UPDATE_CHECK=1 pulumi version";
+      };
+    };
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
index 1f835c0f9325..89ae0e6193d4 100644
--- a/pkgs/development/python-modules/pulumi/default.nix
+++ b/pkgs/development/python-modules/pulumi/default.nix
@@ -1,71 +1,96 @@
 {
   lib,
+  pkgs,
+  pulumiPackages,
   buildPythonPackage,
+  pythonOlder,
+  hatchling,
   protobuf,
-  dill,
   grpcio,
-  pulumi,
-  isPy27,
+  dill,
+  six,
   semver,
-  pip,
-  pytestCheckHook,
   pyyaml,
-  six,
+  debugpy,
+  pip,
+  pytest,
+  pytest-asyncio,
+  pytest-timeout,
+  python,
 }:
-buildPythonPackage rec {
-  inherit (pulumi) version src;
+let
+  inherit (pkgs.pulumi) pname version src;
+  inherit (pulumiPackages) pulumi-language-python;
+  sourceRoot = "${src.name}/sdk/python";
+in
+buildPythonPackage {
+  inherit
+    pname
+    version
+    src
+    sourceRoot
+    ;
 
-  pname = "pulumi";
-  format = "setuptools";
+  outputs = [
+    "out"
+    "dev"
+  ];
 
-  disabled = isPy27;
+  pyproject = true;
 
-  propagatedBuildInputs = [
-    semver
+  disabled = pythonOlder "3.9";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
     protobuf
-    dill
     grpcio
-    pyyaml
+    dill
     six
-  ];
-
-  nativeCheckInputs = [
+    semver
+    pyyaml
+    debugpy
     pip
-    pulumi.pkgs.pulumi-language-python
-    pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "test/" ];
+  pythonRelaxDeps = [
+    "grpcio"
+    "pip"
+    "semver"
+  ];
 
-  sourceRoot = "${src.name}/sdk/python/lib";
+  nativeCheckInputs = [
+    pytest
+    pytest-asyncio
+    pytest-timeout
+    pulumi-language-python
+  ];
 
-  # we apply the modifications done in the pulumi/sdk/python/Makefile
-  # but without the venv code
-  postPatch = ''
-    cp ../../README.md .
-    substituteInPlace setup.py \
-      --replace "3.0.0" "${version}" \
-      --replace "grpcio==1.56.2" "grpcio" \
-      --replace "semver~=2.13" "semver"
+  # https://github.com/pulumi/pulumi/blob/0acaf8060640fdd892abccf1ce7435cd6aae69fe/sdk/python/scripts/test_fast.sh#L10-L11
+  # https://github.com/pulumi/pulumi/blob/0acaf8060640fdd892abccf1ce7435cd6aae69fe/sdk/python/scripts/test_fast.sh#L16
+  installCheckPhase = ''
+    runHook preInstallCheck
+    ${python.executable} -m pytest --ignore=lib/test/automation lib/test
+    pushd lib/test_with_mocks
+    ${python.executable} -m pytest
+    popd
+    runHook postInstallCheck
   '';
 
   # Allow local networking in tests on Darwin
   __darwinAllowLocalNetworking = true;
 
-  # Verify that the version substitution works
-  preCheck = ''
-    pip show "${pname}" | grep "Version: ${version}" > /dev/null \
-      || (echo "ERROR: Version substitution seems to be broken"; exit 1)
-  '';
-
   pythonImportsCheck = [ "pulumi" ];
 
-  meta = with lib; {
+  meta = {
     description = "Modern Infrastructure as Code. Any cloud, any language";
-    homepage = "https://github.com/pulumi/pulumi";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ teto ];
+    homepage = "https://www.pulumi.com";
+    license = lib.licenses.asl20;
     # https://github.com/pulumi/pulumi/issues/16828
-    broken = versionAtLeast protobuf.version "5";
+    broken = lib.versionAtLeast protobuf.version "5";
+    maintainers = with lib.maintainers; [
+      teto
+      tie
+    ];
   };
 }
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
index 93109a69d0b8..f6f5ab016efd 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
@@ -9,7 +9,7 @@ buildGoModule rec {
 
   sourceRoot = "${src.name}/sdk/go/pulumi-language-go";
 
-  vendorHash = "sha256-eHsTEb4Vff2bfADScLSkZiotSSnT1q0bexlUMaWgqbg=";
+  vendorHash = "sha256-mhwmHxZ+I/IdNGpEzXYJWPDKt7Gnun3HuXsjmFme6GI=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
index 3a4c129c13a1..8819fb107afd 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
@@ -4,6 +4,7 @@
   pulumi,
   bash,
   nodejs,
+  python3,
 }:
 buildGoModule rec {
   pname = "pulumi-language-nodejs";
@@ -11,7 +12,7 @@ buildGoModule rec {
 
   sourceRoot = "${src.name}/sdk/nodejs/cmd/pulumi-language-nodejs";
 
-  vendorHash = "sha256-L91qIud8dWx7dWWEcknKUSTJe+f4OBL8wBg6dKUWgkQ=";
+  vendorHash = "sha256-vmFoMxWK5sj3vsBVFAji0Pz2wtf1H3MJhbrkHshDOno=";
 
   ldflags = [
     "-s"
@@ -23,11 +24,13 @@ buildGoModule rec {
     "-skip=^${
       lib.concatStringsSep "$|^" [
         "TestLanguage"
+        "TestGetProgramDependencies"
       ]
     }$"
   ];
 
   nativeCheckInputs = [
+    python3 # for TestNonblockingStdout
     nodejs
   ];
 
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix
index c38daccd2c48..687d9df8bf64 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
 
   sourceRoot = "${src.name}/sdk/python/cmd/pulumi-language-python";
 
-  vendorHash = "sha256-Q8nnYJJN5+W2luY8JQJj1X9KIk9ad511FBywr+0wBNg=";
+  vendorHash = "sha256-2K3EIG0xRcRRJES9h72Sk9V442T6dHZbYxz1uxxEKWI=";
 
   ldflags = [
     "-s"
@@ -22,6 +22,7 @@ buildGoModule rec {
   checkFlags = [
     "-skip=^${
       lib.concatStringsSep "$|^" [
+        "TestLanguage"
         "TestDeterminePulumiPackages"
       ]
     }$"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 618d4192a534..0a26ba4a8ed1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1460,7 +1460,7 @@ self: super: with self; {
 
   pueblo = callPackage ../development/python-modules/pueblo { };
 
-  pulumi = callPackage ../development/python-modules/pulumi { inherit (pkgs) pulumi; };
+  pulumi = callPackage ../development/python-modules/pulumi { };
 
   pulumi-aws = callPackage ../development/python-modules/pulumi-aws { };
 
