From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] pulumiPackages.pulumi-random: 4.14.0 -> 4.18.3
Date: Sat, 29 Mar 2025 01:59:50 +0000
Message-ID: <394166.patch.96ffe591c7d3@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166/commits/96ffe591c7d38751e817e8a7efd095258b20cb73
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pulumi/plugins/pulumi-random/package.nix  | 121 +++++++++++++++---
 .../python-modules/pulumi-random/default.nix  |  51 ++++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 3 files changed, 158 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/python-modules/pulumi-random/default.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix
index 63461ae13713..02bbc11a5a6c 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix
@@ -1,28 +1,119 @@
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
+  pulumi-random,
+  nix-update-script,
 }:
-mkPulumiPackage rec {
-  owner = "pulumi";
-  repo = "pulumi-random";
-  version = "4.14.0";
-  rev = "v${version}";
-  hash = "sha256-1MR7zWNBDbAUoRed7IU80PQxeH18x95MKJKejW5m2Rs=";
-  vendorHash = "sha256-YDuF89F9+pxVq4TNe5l3JlbcqpnJwSTPAP4TwWTriWA=";
-  cmdGen = "pulumi-tfgen-random";
-  cmdRes = "pulumi-resource-random";
-  extraLdflags = [
-    "-X github.com/pulumi/${repo}/provider/v4/pkg/version.Version=v${version}"
+buildGoModule rec {
+  pname = "pulumi-random";
+  version = "4.18.3";
+
+  outputs = [
+    "out"
+    "sdk"
   ];
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-random";
+    tag = "v${version}";
+    hash = "sha256-zOwgpm9v9kk5SThT48FbsYXFrJHc1T1U+yuImznMl2o=";
+  };
+
+  sourceRoot = "${src.name}/provider";
+
+  vendorHash = "sha256-LgVkX6DWUJhXyfhZhYBMxj3XxOJBXlZ4wb7cQwUH2oY=";
+  proxyVendor = true;
+
+  nativeBuildInputs = [
+    pulumi
+    pulumi-go
+    pulumi-nodejs
+    pulumi-python
+    # TODO: add pulumi-aws and pulumi-azure for docs
+    pulumi-converter-terraform
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/pulumi/pulumi-random/provider/v4/pkg/version.Version=${version}"
+  ];
+
+  checkFlags = [
+    # Skip integration tests.
+    # https://github.com/pulumi/pulumi-random/blob/0eb858b05f27ed5446ede61539d8f55d0923be47/provider/provider_program_test.go#L40
+    "-short"
+  ];
+
+  excludedPackages = [
+    "cmd/pulumi-tfgen-random"
+    "shim"
+  ];
+
+  codegen = buildPackages.buildGoModule {
+    pname = "pulumi-tfgen-random";
+    inherit
+      src
+      version
+      sourceRoot
+      vendorHash
+      proxyVendor
+      ldflags
+      ;
+    subPackages = [
+      "cmd/pulumi-tfgen-random"
+      "cmd/pulumi-resource-random/generate.go"
+    ];
+  };
+
+  # https://github.com/pulumi/pulumi-random/blob/0eb858b05f27ed5446ede61539d8f55d0923be47/Makefile#L262
+  postConfigure = ''
+    pushd ..
+    "$codegen"/bin/pulumi-tfgen-random schema --out provider/cmd/pulumi-resource-random
+    popd
+    pushd cmd/pulumi-resource-random
+    VERSION=$version "$codegen"/bin/generate
+    popd
+  '';
+
+  postInstall = ''
+    for lang in go nodejs python; do
+      PULUMI_CONVERT=1 "$codegen"/bin/pulumi-tfgen-random "$lang" --out "$sdk/$lang"
+    done
+    cp -t "$sdk/python" ../README.md
+  '';
+
   __darwinAllowLocalNetworking = true;
-  meta = with lib; {
+
+  passthru.tests.schema = testResourceSchema {
+    package = pulumi-random;
+  };
+
+  passthru.sdks.python = python3Packages.pulumi-random;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v(.*)" ];
+  };
+
+  meta = {
     description = "Pulumi provider that safely enables randomness for resources";
     mainProgram = "pulumi-resource-random";
     homepage = "https://github.com/pulumi/pulumi-random";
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
diff --git a/pkgs/development/python-modules/pulumi-random/default.nix b/pkgs/development/python-modules/pulumi-random/default.nix
new file mode 100644
index 000000000000..248245395599
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-random/default.nix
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
+  inherit (pulumiPackages) pulumi-random;
+  src = pulumi-random.sdk;
+  sourceRoot = "${src.name}-sdk/python";
+in
+buildPythonPackage {
+  inherit (pulumi-random) pname version;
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
+  pythonImportsCheck = [ "pulumi_random" ];
+
+  meta = {
+    description = "Pulumi provider that safely enables randomness for resources";
+    homepage = "https://github.com/pulumi/pulumi-random";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      veehaitch
+      trundle
+      tie
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58b60569d85a..cfab4dbd8e1a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12324,7 +12324,7 @@ self: super: with self; {
 
   pulumi-hcloud = callPackage ../development/python-modules/pulumi-hcloud { };
 
-  pulumi-random = pkgs.pulumiPackages.pulumi-random.sdks.python;
+  pulumi-random = callPackage ../development/python-modules/pulumi-random { };
 
   pure-cdb = callPackage ../development/python-modules/pure-cdb { };
 
