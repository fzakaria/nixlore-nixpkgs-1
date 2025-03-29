From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pulumiPackages.pulumi-command: 0.9.0 -> 1.1.0
Date: Sat, 29 Mar 2025 01:59:48 +0000
Message-ID: <394166.patch.fe0d3ef3d99f@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166/commits/fe0d3ef3d99f272b6292700b5a6f53bab3028b1b
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pulumi/plugins/pulumi-command/package.nix | 108 +++++++++++++++---
 .../python-modules/pulumi-command/default.nix |  51 +++++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 3 files changed, 141 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/python-modules/pulumi-command/default.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix
index 30910187208b..ce96e5b3b0a7 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix
@@ -1,38 +1,108 @@
 {
   lib,
-  mkPulumiPackage,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  buildPackages,
+  python3Packages,
+  testResourceSchema,
+  pulumi,
+  pulumi-go,
+  pulumi-nodejs,
+  pulumi-python,
+  pulumi-command,
+  nix-update-script,
 }:
-mkPulumiPackage rec {
-  owner = "pulumi";
-  repo = "pulumi-command";
-  version = "0.9.0";
-  rev = "v${version}";
-  hash = "sha256-VnbtPhMyTZ4Oy+whOK6Itr2vqUagwZUODONL13fjMaU=";
-  vendorHash = "sha256-MBWDEVA29uzHD3B/iPe68ntGjMM1SCTDq/TL+NgMc6c=";
-  cmdGen = "pulumi-gen-command";
-  cmdRes = "pulumi-resource-command";
-  extraLdflags = [
-    "-X github.com/pulumi/${repo}/provider/pkg/version.Version=v${version}"
+buildGoModule rec {
+  pname = "pulumi-command";
+  version = "1.1.0";
+
+  outputs = [
+    "out"
+    "sdk"
   ];
 
-  postConfigure = ''
-    pushd ..
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-command";
+    tag = "v${version}";
+    hash = "sha256-C0vP3WPj47JKUWlmWmtNLM/GvxGgNv/uZOFdPUcTE2Y=";
+  };
+
+  sourceRoot = "${src.name}/provider";
+
+  vendorHash = "sha256-iixwcsXCiAqef7gx8sUJD7Rmn1GTgHSry0+1PHbtp8M=";
+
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
+    "-X=github.com/pulumi/pulumi-command/provider/pkg/version.Version=${version}"
+  ];
+
+  excludedPackages = [
+    # Contains go.mod so buildGoModule gets confused.
+    "tests"
+  ];
 
-    ${cmdGen} provider/cmd/pulumi-resource-command/schema.json --version ${version}
+  checkFlags = [
+    "-skip=^TestUpgradeLocalCommand$"
+  ];
+
+  codegen = buildPackages.buildGoModule {
+    inherit
+      src
+      pname
+      version
+      sourceRoot
+      vendorHash
+      ldflags
+      ;
+    subPackages = [ "cmd/pulumi-resource-command" ];
+  };
+
+  # https://github.com/pulumi/pulumi-command/blob/9c225f24a5d876fc86e5ae48fb01769ca32edd99/Makefile#L42-L43
+  postConfigure = ''
+    pulumi package get-schema "$codegen/bin/pulumi-resource-command" \
+      >cmd/pulumi-resource-command/schema.json
+  '';
 
-    popd
+  postInstall = ''
+    for lang in go nodejs python; do
+      pulumi package gen-sdk cmd/pulumi-resource-command/schema.json \
+        --language "$lang" --version "$version" --out "$sdk"
+    done
+    cp -t "$sdk/python" ../README.md
   '';
 
   __darwinAllowLocalNetworking = true;
+  __impureHostDeps = lib.optional stdenv.buildPlatform.isDarwin "/dev/stderr";
+
+  passthru.tests.schema = testResourceSchema {
+    package = pulumi-command;
+  };
+
+  passthru.sdks.python = python3Packages.pulumi-command;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v(.*)" ];
+  };
 
-  meta = with lib; {
+  meta = {
     description = "Pulumi provider to execute commands and scripts either locally or remotely as part of the Pulumi resource model";
     mainProgram = "pulumi-resource-command";
     homepage = "https://github.com/pulumi/pulumi-command";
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
diff --git a/pkgs/development/python-modules/pulumi-command/default.nix b/pkgs/development/python-modules/pulumi-command/default.nix
new file mode 100644
index 000000000000..d34885f18de2
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-command/default.nix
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
+  inherit (pulumiPackages) pulumi-command;
+  src = pulumi-command.sdk;
+  sourceRoot = "${src.name}-sdk/python";
+in
+buildPythonPackage {
+  inherit (pulumi-command) pname version;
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
+  pythonImportsCheck = [ "pulumi_command" ];
+
+  meta = {
+    description = "Pulumi provider to execute commands and scripts either locally or remotely as part of the Pulumi resource model";
+    homepage = "https://github.com/pulumi/pulumi-command";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      veehaitch
+      trundle
+      tie
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28f6b89ca8e1..578b9f3e4cdc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12320,7 +12320,7 @@ self: super: with self; {
 
   pulumi-azure-native = callPackage ../development/python-modules/pulumi-azure-native { };
 
-  pulumi-command = pkgs.pulumiPackages.pulumi-command.sdks.python;
+  pulumi-command = callPackage ../development/python-modules/pulumi-command { };
 
   pulumi-hcloud = pkgs.pulumiPackages.pulumi-hcloud.sdks.python;
 
