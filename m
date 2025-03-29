From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pulumiPackages.pulumi-aws-native: 0.38.0 -> 1.34.0
Date: Sat, 29 Mar 2025 01:59:46 +0000
Message-ID: <394166.patch.e37dc4cf93d0@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166/commits/e37dc4cf93d034aa6c60743a50e2ec6e676cb39e
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/pulumi-aws-native/docs.json       |   4 +
 .../plugins/pulumi-aws-native/package.nix     | 131 +++++++++++++++---
 .../plugins/pulumi-aws-native/update-docs.py  |  79 +++++++++++
 .../pulumi-aws-native/default.nix             |  51 +++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 5 files changed, 246 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/docs.json
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/update-docs.py
 create mode 100644 pkgs/development/python-modules/pulumi-aws-native/default.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/docs.json b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/docs.json
new file mode 100644
index 000000000000..e338cb314d69
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/docs.json
@@ -0,0 +1,4 @@
+{
+  "url": "https://github.com/cdklabs/awscdk-service-spec/raw/4e8554eaccf27137ca2c0d40403ea30f170977dc/sources/CloudFormationDocumentation/CloudFormationDocumentation.json",
+  "hash": "sha256-La1T518SwNa8NtalH4t6ZCYNb1jREzKp/HKtXemU4HQ="
+}
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix
index af57f166b702..3aada685cda9 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix
@@ -1,39 +1,130 @@
 {
   lib,
-  mkPulumiPackage,
+  fetchurl,
+  fetchFromGitHub,
+  buildGoModule,
+  buildPackages,
+  python3Packages,
+  testResourceSchema,
+  pulumi,
+  pulumi-go,
+  pulumi-nodejs,
+  pulumi-python,
+  pulumi-aws-native,
+  nix-update-script,
+  writers,
+  _experimental-update-script-combinators,
 }:
-mkPulumiPackage rec {
-  owner = "pulumi";
-  repo = "pulumi-aws-native";
-  version = "0.38.0";
-  rev = "v${version}";
-  hash = "sha256-v7jNPCrjtfi9KYD4RhiphMIpV23g/CBV/sKPBkMulu0=";
-  vendorHash = "sha256-Yu9tNakwXWYdrjzI6/MFRzVBhJAEOjsmq9iBAQlR0AI=";
-  cmdGen = "pulumi-gen-aws-native";
-  cmdRes = "pulumi-resource-aws-native";
-  extraLdflags = [
-    "-X github.com/pulumi/${repo}/provider/pkg/version.Version=v${version}"
+buildGoModule rec {
+  pname = "pulumi-aws-native";
+  version = "1.34.0";
+
+  outputs = [
+    "out"
+    "sdk"
   ];
 
-  fetchSubmodules = true;
-  postConfigure = ''
-    pushd ..
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-aws-native";
+    tag = "v${version}";
+    hash = "sha256-0X9DVTmMEojv85h8mXy+/R/dxMVqZGff5qoTtq9ombk=";
+    fetchSubmodules = true;
+  };
+
+  # From $src/.docs.version file. Automatically updated by updateScript.
+  cloudFormationDocumentation = fetchurl (lib.importJSON ./docs.json);
+
+  sourceRoot = "${src.name}/provider";
+
+  vendorHash = "sha256-A54jvbaZo+SzGV1LWBQo7D1DX4RJmqjuNkZVXjHbgbU=";
 
-    ${cmdGen} schema aws-cloudformation-schema ${version}
+  nativeBuildInputs = [
+    pulumi
+    pulumi-go
+    pulumi-nodejs
+    pulumi-python
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/pulumi/pulumi-aws-native/provider/pkg/version.Version=${version}"
+  ];
+
+  checkFlags = [
+    # Skip integration tests.
+    # https://github.com/pulumi/pulumi-aws-native/blob/87838177749c7491e562f074b943b8e9434309c1/provider/pkg/provider/provider_2e2_test.go#L84
+    "-short"
+    # Requires pulumi and pulumi-language-yaml.
+    "-skip=^TestE2eSnapshots$"
+  ];
+
+  excludedPackages = [
+    "cmd/pulumi-gen-aws-native"
+    "tools/ref-parser"
+  ];
 
+  codegen = buildPackages.buildGoModule {
+    pname = "pulumi-gen-aws-native";
+    inherit
+      src
+      version
+      sourceRoot
+      vendorHash
+      ldflags
+      ;
+    subPackages = [ "cmd/pulumi-gen-aws-native" ];
+  };
+
+  postUnpack = ''
+    chmod -R +w "$sourceRoot"/..
+    mkdir "$sourceRoot"/../aws-cloudformation-docs
+    cp -T "$cloudFormationDocumentation" "$sourceRoot"/../aws-cloudformation-docs/CloudFormationDocumentation.json
+  '';
+
+  # https://github.com/pulumi/pulumi-aws-native/blob/87838177749c7491e562f074b943b8e9434309c1/Makefile#L70
+  postConfigure = ''
+    pushd ..
+    "$codegen"/bin/pulumi-gen-aws-native \
+      -schema-folder aws-cloudformation-schema \
+      -version "$version" \
+      -metadata-folder meta \
+      schema
     popd
   '';
 
+  postInstall = ''
+    for lang in go nodejs python; do
+      pulumi package gen-sdk cmd/pulumi-resource-aws-native/schema.json \
+        --language "$lang" --version "$version" --out "$sdk"
+    done
+    cp -t "$sdk/python" ../README.md
+  '';
+
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
-    description = "Native AWS Pulumi Provider";
+  passthru.tests.schema = testResourceSchema {
+    package = pulumi-aws-native;
+    version = null;
+  };
+
+  passthru.sdks.python = python3Packages.pulumi-aws-native;
+
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script { extraArgs = [ "--version-regex=v(.*)" ]; })
+    (writers.writePython3 "pulumi-aws-native-update-docs" { } ./update-docs.py)
+  ];
+
+  meta = {
+    description = "Native Pulumi package for creating and managing Amazon Web Services (AWS) resources";
     mainProgram = "pulumi-resource-aws-native";
     homepage = "https://github.com/pulumi/pulumi-aws-native";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       veehaitch
       trundle
+      tie
     ];
   };
 }
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/update-docs.py b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/update-docs.py
new file mode 100644
index 000000000000..3e1c9da571a0
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/update-docs.py
@@ -0,0 +1,79 @@
+import json
+import pathlib
+import subprocess
+import tempfile
+import urllib.request
+
+nixpkgs_path = pathlib.Path(
+    subprocess.run(
+        [
+            "git",
+            "rev-parse",
+            "--show-toplevel",
+        ],
+        stdout=subprocess.PIPE,
+        text=True,
+        check=True,
+    ).stdout.rstrip()
+)
+
+with tempfile.TemporaryDirectory() as work_dir:
+    result_path = pathlib.Path(work_dir) / "result"
+    subprocess.run(
+        [
+            "nix",
+            "--extra-experimental-features",
+            "nix-command flakes",
+            "build",
+            "--out-link",
+            str(result_path),
+            "--file",
+            str(nixpkgs_path),
+            "pulumiPackages.pulumi-aws-native.src",
+        ],
+        check=True,
+    )
+    docs_version = (result_path / ".docs.version").read_text().rstrip()
+
+assert len(docs_version) == 40  # Git SHA1
+
+docs_url = (
+    f"https://github.com/cdklabs/awscdk-service-spec/raw/{docs_version}"
+    "/sources/CloudFormationDocumentation/CloudFormationDocumentation.json"
+)
+
+with tempfile.NamedTemporaryFile(mode="wb") as t:
+    urllib.request.urlretrieve(docs_url, t.name)
+    docs_hash = subprocess.run(
+        [
+            "nix",
+            "--extra-experimental-features",
+            "nix-command",
+            "hash",
+            "file",
+            "--",
+            t.name,
+        ],
+        stdout=subprocess.PIPE,
+        text=True,
+        check=True,
+    ).stdout.rstrip()
+
+docs_path = pathlib.Path(
+    "pkgs",
+    "by-name",
+    "pu",
+    "pulumi",
+    "plugins",
+    "pulumi-aws-native",
+    "docs.json",
+)
+
+fetchurl_args = {
+    "url": docs_url,
+    "hash": docs_hash,
+}
+
+(nixpkgs_path / docs_path).write_text(
+    json.dumps(fetchurl_args, indent=2) + "\n"
+)
diff --git a/pkgs/development/python-modules/pulumi-aws-native/default.nix b/pkgs/development/python-modules/pulumi-aws-native/default.nix
new file mode 100644
index 000000000000..885f7b672628
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-aws-native/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  pulumiPackages,
+  buildPythonPackage,
+  pythonOlder,
+  setuptools,
+  parver,
+  pulumi,
+  semver,
+  typing-extensions,
+}:
+let
+  inherit (pulumiPackages) pulumi-aws-native;
+  src = pulumi-aws-native.sdk;
+  sourceRoot = "${src.name}-sdk/python";
+in
+buildPythonPackage {
+  inherit (pulumi-aws-native) pname version;
+  inherit src sourceRoot;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    parver
+    pulumi
+    semver
+  ]
+  ++ lib.optional (pythonOlder "3.11") typing-extensions;
+
+  pythonImportsCheck = [ "pulumi_aws_native" ];
+
+  meta = {
+    description = "Native Pulumi package for creating and managing Amazon Web Services (AWS) resources";
+    homepage = "https://github.com/pulumi/pulumi-aws-native";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      veehaitch
+      trundle
+      tie
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a8500b0412d..87d00ef729ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12316,7 +12316,7 @@ self: super: with self; {
 
   pulumi-aws = callPackage ../development/python-modules/pulumi-aws { };
 
-  pulumi-aws-native = pkgs.pulumiPackages.pulumi-aws-native.sdks.python;
+  pulumi-aws-native = callPackage ../development/python-modules/pulumi-aws-native { };
 
   pulumi-azure-native = pkgs.pulumiPackages.pulumi-azure-native.sdks.python;
 
