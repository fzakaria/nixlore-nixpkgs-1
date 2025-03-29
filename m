From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] pulumiPackages.pulumi-yandex-unofficial: 0.98.0 -> 0.99.1
Date: Sat, 29 Mar 2025 01:59:51 +0000
Message-ID: <394166.patch.83a11193ff13@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166/commits/83a11193ff13ed23315b77acd7012542531d3d51
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pulumi-yandex-unofficial/package.nix      | 112 ++++++++++++++----
 .../pulumi-yandex-unofficial/default.nix      |  49 ++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 141 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/python-modules/pulumi-yandex-unofficial/default.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix
index f74d82ec1268..729339100750 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix
@@ -1,32 +1,100 @@
 {
   lib,
-  mkPulumiPackage,
+  fetchFromGitHub,
+  buildGoModule,
+  buildPackages,
+  python3Packages,
+  testResourceSchema,
+  pulumi-yandex-unofficial,
+  nix-update-script,
 }:
-# Note that we are not using https://github.com/pulumi/pulumi-yandex because
-# it has been archived in 2022.
-mkPulumiPackage rec {
-  owner = "Regrau";
-  repo = "pulumi-yandex";
-  version = "0.98.0";
-  rev = "v${version}";
-  hash = "sha256-Olwl4JNrJUiJaGha7ZT0Qb0+6hRKxOOy06eKMJfYf0I=";
-  vendorHash = "sha256-8mu0msSq59f5GZNo7YIGuNTYealGyEL9kwk0jCcSO68=";
-  cmdGen = "pulumi-tfgen-yandex";
-  cmdRes = "pulumi-resource-yandex";
-  extraLdflags = [
-    "-X github.com/regrau/${repo}/provider/pkg/version.Version=v${version}"
+buildGoModule rec {
+  pname = "pulumi-yandex-unofficial";
+  version = "0.99.1";
+
+  outputs = [
+    "out"
+    "sdk"
   ];
-  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "Regrau";
+    repo = "pulumi-yandex";
+    tag = "v${version}";
+    hash = "sha256-LCWrt5TIvzXssLjV523K27LWzd+za88WLzgbLLnK+sw=";
+  };
+
+  sourceRoot = "${src.name}/provider";
+
+  vendorHash = "sha256-fGFLyywt48iDTCvfhUYkVZTWgcIpr9NtSIczq5j6NrE=";
+  proxyVendor = true;
+
   env.GOWORK = "off";
-  meta = with lib; {
-    description = "Unofficial Yandex Cloud Resource Provider";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/regrau/pulumi-yandex/provider/pkg/version.Version=${version}"
+  ];
+
+  excludedPackages = [
+    "cmd/pulumi-tfgen-yandex"
+  ];
+
+  codegen = buildPackages.buildGoModule {
+    pname = "pulumi-tfgen-yandex";
+    inherit
+      src
+      version
+      sourceRoot
+      vendorHash
+      proxyVendor
+      ldflags
+      ;
+    env.GOWORK = "off";
+    subPackages = [
+      "cmd/pulumi-tfgen-yandex"
+      "cmd/pulumi-resource-yandex/generate.go"
+    ];
+  };
+
+  # https://github.com/Regrau/pulumi-yandex/blob/5c5e918ddf95f906752c020b7d6094154d759944/Makefile#L53
+  postConfigure = ''
+    pushd ..
+    "$codegen"/bin/pulumi-tfgen-yandex schema --out provider/cmd/pulumi-resource-yandex
+    popd
+    pushd cmd/pulumi-resource-yandex
+    VERSION=$version "$codegen"/bin/generate
+    popd
+  '';
+
+  postInstall = ''
+    for lang in go nodejs python; do
+      "$codegen"/bin/pulumi-tfgen-yandex "$lang" --out "$sdk/$lang"
+    done
+    cp -t "$sdk/python" ../README.md
+    substituteInPlace "$sdk/python/setup.py" \
+      --replace-fail 'VERSION = "0.0.0"' "VERSION = \"$version\""
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.tests.schema = testResourceSchema {
+    name = "yandex";
+    package = pulumi-yandex-unofficial;
+  };
+
+  passthru.sdks.python = python3Packages.pulumi-yandex-unofficial;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unofficial Pulumi package for creating and managing Yandex Cloud resources";
+    mainProgram = "pulumi-resource-yandex";
     homepage = "https://github.com/Regrau/pulumi-yandex";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       tie
-      veehaitch
-      trundle
     ];
-    mainProgram = cmdRes;
   };
 }
diff --git a/pkgs/development/python-modules/pulumi-yandex-unofficial/default.nix b/pkgs/development/python-modules/pulumi-yandex-unofficial/default.nix
new file mode 100644
index 000000000000..00a40c8a7c1d
--- /dev/null
+++ b/pkgs/development/python-modules/pulumi-yandex-unofficial/default.nix
@@ -0,0 +1,49 @@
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
+  inherit (pulumiPackages) pulumi-yandex-unofficial;
+  src = pulumi-yandex-unofficial.sdk;
+  sourceRoot = "${src.name}-sdk/python";
+in
+buildPythonPackage {
+  inherit (pulumi-yandex-unofficial) pname version;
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
+  pythonImportsCheck = [ "pulumi_yandex_unofficial" ];
+
+  meta = {
+    description = "Unofficial Pulumi package for creating and managing Yandex Cloud resources";
+    homepage = "https://github.com/pulumi/pulumi-yandex";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      tie
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfab4dbd8e1a..ad721ccf9efe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12326,6 +12326,8 @@ self: super: with self; {
 
   pulumi-random = callPackage ../development/python-modules/pulumi-random { };
 
+  pulumi-yandex-unofficial = callPackage ../development/python-modules/pulumi-yandex-unofficial { };
+
   pure-cdb = callPackage ../development/python-modules/pure-cdb { };
 
   pure-eval = callPackage ../development/python-modules/pure-eval { };
