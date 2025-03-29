From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pulumiPackages.pulumi-azure-native: 2.13.0 -> 3.8.0
Date: Sat, 29 Mar 2025 01:59:47 +0000
Message-ID: <394166.patch.04d3ec80497a@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166/commits/04d3ec80497aad51f4fa1e7403d63ef8e5ca9066
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/pulumi-azure-native/package.nix   | 139 ++++++++++++++----
 .../pulumi-azure-native/default.nix           |  51 +++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 3 files changed, 165 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/python-modules/pulumi-azure-native/default.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
index 75356bff0221..0cdbb04da8e2 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
@@ -1,44 +1,131 @@
 {
   lib,
-  mkPulumiPackage,
+  fetchFromGitHub,
+  buildGoModule,
+  buildPackages,
+  python3Packages,
+  testResourceSchema,
+  pulumi,
+  pulumi-nodejs,
+  pulumi-python,
+  pulumi-azure-native,
+  nix-update-script,
 }:
-mkPulumiPackage rec {
-  owner = "pulumi";
-  repo = "pulumi-azure-native";
-  version = "2.13.0";
-  rev = "v${version}";
-  hash = "sha256-YyJxACeXyY7hZkTbLXT/ASNWa1uv9h3cvPoItR183fU=";
-  vendorHash = "sha256-20wHbNE/fenxP9wgTSzAnx6b1UYlw4i1fi6SesTs0sc=";
-  cmdGen = "pulumi-gen-azure-native";
-  cmdRes = "pulumi-resource-azure-native";
-  extraLdflags = [
-    "-X github.com/pulumi/${repo}/v2/provider/pkg/version.Version=${version}"
+buildGoModule rec {
+  pname = "pulumi-azure-native";
+  version = "3.8.0";
+
+  outputs = [
+    "out"
+    "sdk"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-azure-native";
+    tag = "v${version}";
+    hash = "sha256-7LHzTFBGXamAWq8uMeDE7O19yx/jNmhmLaWPBmwIsrk=";
+    fetchSubmodules = true;
+  };
+
+  sourceRoot = "${src.name}/provider";
+
+  vendorHash = "sha256-JPkgwhOgyrfWZaEzs6FpN54OhnbJjNQqwrDGFqrK9FY=";
+
+  nativeBuildInputs = [
+    pulumi
+    pulumi-nodejs
+    pulumi-python
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/pulumi/pulumi-azure-native/v2/provider/pkg/version.Version=${version}"
+  ];
+
+  checkFlags = [
+    # Skip integration tests.
+    # https://github.com/pulumi/pulumi-azure-native/blob/ef5931469519463ce7053e34b40fa6e969bd0302/provider/pkg/provider/provider_e2e_test.go#L149
+    "-short"
+    # Also an integration test, but not marked with t.Short.
+    # https://github.com/pulumi/pulumi-azure-native/blame/4b50bddc5be536b3bd359cbcc7925ff59ded2a12/provider/pkg/provider/provider_parameterize_test.go#L336
+    "-skip=^TestParameterizePackageAdd$"
+  ];
+
+  excludedPackages = [
+    "cmd/pulumi-gen-azure-native"
   ];
-  postConfigure = ''
-    pushd ..
 
-    chmod +w . provider/cmd/${cmdRes} sdk/
-    chmod -R +w reports/ versions/
-    mkdir bin
-    ${cmdGen} schema ${version}
+  codegen = buildPackages.buildGoModule {
+    pname = "pulumi-gen-azure-native";
+    inherit
+      src
+      version
+      sourceRoot
+      vendorHash
+      ldflags
+      ;
+    # https://github.com/pulumi/pulumi-azure-native/blob/ef5931469519463ce7053e34b40fa6e969bd0302/Makefile#L314
+    postConfigure = ''
+      pushd ..
+      cp -T \
+        "versions/v''${version%%.*}.yaml" \
+        provider/pkg/versionLookup/default-versions.yaml
+      popd
+    '';
+    subPackages = [ "cmd/pulumi-gen-azure-native" ];
+  };
 
-    cp bin/schema-full.json provider/cmd/${cmdRes}
-    cp bin/metadata-compact.json provider/cmd/${cmdRes}
+  postUnpack = ''
+    chmod -R +w "$sourceRoot"/..
+  '';
 
+  # https://github.com/pulumi/pulumi-azure-native/blob/ef5931469519463ce7053e34b40fa6e969bd0302/Makefile#L308
+  postConfigure = ''
+    pushd ..
+    rm provider/cmd/pulumi-resource-azure-native/schema.json
+    "$codegen"/bin/pulumi-gen-azure-native schema
+    cp -t provider/cmd/pulumi-resource-azure-native \
+      bin/schema-full.json bin/metadata-compact.json
+    cp -T \
+      "versions/v''${version%%.*}.yaml" \
+      provider/pkg/versionLookup/default-versions.yaml
     popd
+  '';
 
-    VERSION=v${version} go generate cmd/${cmdRes}/main.go
+  postInstall = ''
+    pushd ..
+    "$codegen"/bin/pulumi-gen-azure-native go
+    mkdir -p "$sdk/go"
+    cp -r -T "sdk/pulumi-azure-native-sdk" "$sdk/go"
+    for lang in nodejs python; do
+      pulumi package gen-sdk bin/schema-full.json \
+        --language "$lang" --version "$version" --out "$sdk"
+    done
+    popd
+    cp -t "$sdk/python" ../README.md
   '';
-  fetchSubmodules = true;
+
   __darwinAllowLocalNetworking = true;
-  meta = with lib; {
-    description = "Native Azure Pulumi Provider";
+
+  passthru.tests.schema = testResourceSchema {
+    package = pulumi-azure-native;
+  };
+
+  passthru.sdks.python = python3Packages.pulumi-azure-native;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Native Pulumi package for creating and managing Azure resources";
     mainProgram = "pulumi-resource-azure-native";
     homepage = "https://github.com/pulumi/pulumi-azure-native";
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
diff --git a/pkgs/development/python-modules/pulumi-azure-native/default.nix b/pkgs/development/python-modules/pulumi-azure-native/default.nix
new file mode 100644
index 000000000000..aa8e604e4f08
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-azure-native/default.nix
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
+  inherit (pulumiPackages) pulumi-azure-native;
+  src = pulumi-azure-native.sdk;
+  sourceRoot = "${src.name}-sdk/python";
+in
+buildPythonPackage {
+  inherit (pulumi-azure-native) pname version;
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
+  pythonImportsCheck = [ "pulumi_azure_native" ];
+
+  meta = {
+    description = "Native Pulumi package for creating and managing Azure resources";
+    homepage = "https://github.com/pulumi/pulumi-azure-native";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      veehaitch
+      trundle
+      tie
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87d00ef729ac..28f6b89ca8e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12318,7 +12318,7 @@ self: super: with self; {
 
   pulumi-aws-native = callPackage ../development/python-modules/pulumi-aws-native { };
 
-  pulumi-azure-native = pkgs.pulumiPackages.pulumi-azure-native.sdks.python;
+  pulumi-azure-native = callPackage ../development/python-modules/pulumi-azure-native { };
 
   pulumi-command = pkgs.pulumiPackages.pulumi-command.sdks.python;
 
