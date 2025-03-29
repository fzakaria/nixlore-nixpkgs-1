From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pulumiPackages.pulumi-hcloud: 1.20.4 -> 1.24.0
Date: Sat, 29 Mar 2025 01:59:49 +0000
Message-ID: <394166.patch.c54ee34866e9@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166/commits/c54ee34866e91a3d2638ee15e8f0202d12d6b1cf
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pulumi/plugins/pulumi-hcloud/package.nix  | 123 +++++++++++++++---
 .../python-modules/pulumi-hcloud/default.nix  |  50 +++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 3 files changed, 158 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/python-modules/pulumi-hcloud/default.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud/package.nix
index c55187240826..cad6d698ed62 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud/package.nix
@@ -1,25 +1,116 @@
 {
   lib,
-  mkPulumiPackage,
+  fetchFromGitHub,
+  buildGoModule,
+  buildPackages,
+  python3Packages,
+  testResourceSchema,
+  pulumi,
+  pulumi-go,
+  pulumi-nodejs,
+  pulumi-python,
+  pulumi-converter-terraform,
+  pulumi-hcloud,
+  nix-update-script,
 }:
-mkPulumiPackage rec {
-  owner = "pulumi";
-  repo = "pulumi-hcloud";
-  version = "1.20.4";
-  rev = "v${version}";
-  hash = "sha256-m9MRXDTSC0K1raoH9gKPuxdwvUEnZ/ulp32xlY1Hsdo=";
-  vendorHash = "sha256-u3mxaOEXQod1MDFxo85YdOb6Bx/9G5uaa3ykhnmcqCg=";
-  cmdGen = "pulumi-tfgen-hcloud";
-  cmdRes = "pulumi-resource-hcloud";
-  extraLdflags = [
-    "-X=github.com/pulumi/${repo}/provider/pkg/version.Version=v${version}"
+buildGoModule rec {
+  pname = "pulumi-hcloud";
+  version = "1.24.0";
+
+  outputs = [
+    "out"
+    "sdk"
   ];
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-hcloud";
+    tag = "v${version}";
+    hash = "sha256-GvAKXsilg7C9kKgNULjqzeHBYoVl3fZAoCdOZBXCbgM=";
+  };
+
+  sourceRoot = "${src.name}/provider";
+
+  vendorHash = "sha256-bY4YdB1aMaUvpP7UZuaEonlmxRzlnvXfZXcUdVeMWag=";
+  proxyVendor = true;
+
+  nativeBuildInputs = [
+    pulumi
+    pulumi-go
+    pulumi-nodejs
+    pulumi-python
+    # TODO: add pulumi-std for docs
+    pulumi-converter-terraform
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/pulumi/pulumi-hcloud/provider/pkg/version.Version=${version}"
+  ];
+
+  checkFlags = [
+    # Skip integration tests.
+    # https://github.com/pulumi/pulumi-hcloud/blob/85451a144fdb627dd190e62d1f1400f665223fd5/provider/provider_program_test.go#L34
+    "-short"
+  ];
+
+  excludedPackages = [
+    "cmd/pulumi-tfgen-hcloud"
+  ];
+
+  codegen = buildPackages.buildGoModule {
+    pname = "pulumi-tfgen-hcloud";
+    inherit
+      src
+      version
+      sourceRoot
+      vendorHash
+      proxyVendor
+      ldflags
+      ;
+    subPackages = [
+      "cmd/pulumi-tfgen-hcloud"
+      "cmd/pulumi-resource-hcloud/generate.go"
+    ];
+  };
+
+  # https://github.com/pulumi/pulumi-hcloud/blob/85451a144fdb627dd190e62d1f1400f665223fd5/Makefile#L259
+  postConfigure = ''
+    pushd ..
+    "$codegen"/bin/pulumi-tfgen-hcloud schema --out provider/cmd/pulumi-resource-hcloud
+    popd
+    pushd cmd/pulumi-resource-hcloud
+    VERSION=$version "$codegen"/bin/generate
+    popd
+  '';
+
+  postInstall = ''
+    for lang in go nodejs python; do
+      PULUMI_CONVERT=1 "$codegen"/bin/pulumi-tfgen-hcloud "$lang" --out "$sdk/$lang"
+    done
+    cp -t "$sdk/python" ../README.md
+  '';
+
   __darwinAllowLocalNetworking = true;
-  meta = with lib; {
-    description = "Hetzner Cloud Pulumi resource package, providing multi-language access to Hetzner Cloud";
+
+  passthru.tests.schema = testResourceSchema {
+    package = pulumi-hcloud;
+  };
+
+  passthru.sdks.python = python3Packages.pulumi-hcloud;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v(.*)" ];
+  };
+
+  meta = {
+    description = "Pulumi package for creating and managing Hetzner Cloud resources";
     mainProgram = "pulumi-resource-hcloud";
     homepage = "https://github.com/pulumi/pulumi-hcloud";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ tie ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      tie
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/pulumi-hcloud/default.nix b/pkgs/development/python-modules/pulumi-hcloud/default.nix
new file mode 100644
index 000000000000..d50cac33c19b
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-hcloud/default.nix
@@ -0,0 +1,50 @@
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
+  inherit (pulumiPackages) pulumi-hcloud;
+  src = pulumi-hcloud.sdk;
+  sourceRoot = "${src.name}-sdk/python";
+in
+buildPythonPackage {
+  inherit (pulumi-hcloud) pname version;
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
+  pythonImportsCheck = [ "pulumi_hcloud" ];
+
+  meta = {
+    description = "Pulumi package for creating and managing Hetzner Cloud resources";
+    homepage = "https://github.com/pulumi/pulumi-hcloud";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      albertodvp
+      tie
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 578b9f3e4cdc..58b60569d85a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12322,7 +12322,7 @@ self: super: with self; {
 
   pulumi-command = callPackage ../development/python-modules/pulumi-command { };
 
-  pulumi-hcloud = pkgs.pulumiPackages.pulumi-hcloud.sdks.python;
+  pulumi-hcloud = callPackage ../development/python-modules/pulumi-hcloud { };
 
   pulumi-random = pkgs.pulumiPackages.pulumi-random.sdks.python;
 
