From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pulumiPackages: move implementation to pkgs/by-name/pu/pulumi/plugins
Date: Mon, 03 Mar 2025 17:03:46 +0000
Message-ID: <386789.patch.f6d23ee78eec@nixpkgs.nixlore.dev>
In-Reply-To: <386789@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789/commits/f6d23ee78eec3ec9993374b6fde970b85c2e963a
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pu/pulumi/extra/mk-pulumi-package.nix     | 137 ++++++++++++++++++
 pkgs/by-name/pu/pulumi/package.nix            |   3 +-
 pkgs/by-name/pu/pulumi/plugins.nix            |  16 ++
 .../pu/pulumi/plugins/pulumi-aws-native.nix   |  39 +++++
 .../pu/pulumi/plugins/pulumi-azure-native.nix |  44 ++++++
 .../pu/pulumi/plugins/pulumi-command.nix      |  38 +++++
 .../pu/pulumi/plugins/pulumi-hcloud.nix       |  25 ++++
 .../pu/pulumi/plugins/pulumi-language-go.nix  |  40 +++++
 .../pulumi/plugins/pulumi-language-nodejs.nix |  57 ++++++++
 .../pulumi/plugins/pulumi-language-python.nix |  57 ++++++++
 .../pu/pulumi/plugins/pulumi-random.nix       |  28 ++++
 .../plugins/pulumi-yandex-unofficial.nix      |  32 ++++
 pkgs/tools/admin/pulumi-packages/base.nix     | 137 ------------------
 pkgs/tools/admin/pulumi-packages/default.nix  |  16 --
 .../pulumi-packages/pulumi-aws-native.nix     |  39 -----
 .../pulumi-packages/pulumi-azure-native.nix   |  44 ------
 .../admin/pulumi-packages/pulumi-command.nix  |  38 -----
 .../admin/pulumi-packages/pulumi-hcloud.nix   |  25 ----
 .../pulumi-packages/pulumi-language-go.nix    |  40 -----
 .../pulumi-language-nodejs.nix                |  57 --------
 .../pulumi-language-python.nix                |  57 --------
 .../admin/pulumi-packages/pulumi-random.nix   |  28 ----
 .../pulumi-yandex-unofficial.nix              |  32 ----
 pkgs/top-level/all-packages.nix               |   4 +-
 24 files changed, 515 insertions(+), 518 deletions(-)
 create mode 100644 pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-command.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-language-go.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-language-nodejs.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-language-python.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-random.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial.nix
 delete mode 100644 pkgs/tools/admin/pulumi-packages/base.nix
 delete mode 100644 pkgs/tools/admin/pulumi-packages/default.nix
 delete mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-aws-native.nix
 delete mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-azure-native.nix
 delete mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-command.nix
 delete mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-hcloud.nix
 delete mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
 delete mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
 delete mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix
 delete mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-random.nix
 delete mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix

diff --git a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
new file mode 100644
index 000000000000..5c5e9c687469
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
@@ -0,0 +1,137 @@
+{ buildGoModule
+, fetchFromGitHub
+, python3Packages
+}:
+let
+  mkBasePackage =
+    { pname
+    , src
+    , version
+    , vendorHash
+    , cmd
+    , extraLdflags
+    , env
+    , ...
+    }@args: buildGoModule (rec {
+      inherit pname src vendorHash version env;
+
+      sourceRoot = "${src.name}/provider";
+
+      subPackages = [ "cmd/${cmd}" ];
+
+      doCheck = false;
+
+      ldflags = [
+        "-s"
+        "-w"
+      ] ++ extraLdflags;
+    } // args);
+
+  mkPythonPackage =
+    { meta
+    , pname
+    , src
+    , version
+    , ...
+    }: python3Packages.callPackage
+      ({ buildPythonPackage, pythonOlder, parver, pip, pulumi, semver, setuptools }:
+      buildPythonPackage {
+        inherit pname meta src version;
+        format = "pyproject";
+
+        disabled = pythonOlder "3.7";
+
+        sourceRoot = "${src.name}/sdk/python";
+
+        propagatedBuildInputs = [
+          parver
+          pulumi
+          semver
+          setuptools
+        ];
+
+        postPatch = ''
+          if [[ -e "pyproject.toml" ]]; then
+            sed -i \
+              -e 's/^  version = .*/  version = "${version}"/g' \
+              pyproject.toml
+          else
+            sed -i \
+               -e 's/^VERSION = .*/VERSION = "${version}"/g' \
+               -e 's/^PLUGIN_VERSION = .*/PLUGIN_VERSION = "${version}"/g' \
+               setup.py
+          fi
+        '';
+
+        # Auto-generated; upstream does not have any tests.
+        # Verify that the version substitution works
+        checkPhase = ''
+          runHook preCheck
+
+          ${pip}/bin/pip show "${pname}" | grep "Version: ${version}" > /dev/null \
+            || (echo "ERROR: Version substitution seems to be broken"; exit 1)
+
+          runHook postCheck
+        '';
+
+        pythonImportsCheck = [
+          (builtins.replaceStrings [ "-" ] [ "_" ] pname)
+        ];
+      })
+      { };
+in
+{ owner
+, repo
+, rev
+, version
+, hash
+, vendorHash
+, cmdGen
+, cmdRes
+, extraLdflags
+, env ? { }
+, meta
+, fetchSubmodules ? false
+, ...
+}@args:
+let
+  src = fetchFromGitHub {
+    name = "source-${repo}-${rev}";
+    inherit owner repo rev hash fetchSubmodules;
+  };
+
+  pulumi-gen = mkBasePackage rec {
+    inherit src version vendorHash extraLdflags env;
+
+    cmd = cmdGen;
+    pname = cmdGen;
+  };
+in
+mkBasePackage ({
+  inherit meta src version vendorHash extraLdflags env;
+
+  pname = repo;
+
+  nativeBuildInputs = [
+    pulumi-gen
+  ];
+
+  cmd = cmdRes;
+
+  postConfigure = ''
+    pushd ..
+
+    chmod +w sdk/
+    ${cmdGen} schema
+
+    popd
+
+    VERSION=v${version} go generate cmd/${cmdRes}/main.go
+  '';
+
+  passthru.sdks.python = mkPythonPackage {
+    inherit meta src version;
+
+    pname = repo;
+  };
+} // args)
diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index 662580d68120..9909de24fef2 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -10,7 +10,6 @@
   callPackage,
   testers,
   pulumi,
-  pulumiPackages,
 }:
 buildGoModule rec {
   pname = "pulumi";
@@ -116,7 +115,7 @@ buildGoModule rec {
   '';
 
   passthru = {
-    pkgs = pulumiPackages;
+    pkgs = callPackage ./plugins.nix { };
     withPackages = callPackage ./with-packages.nix { };
     tests = {
       version = testers.testVersion {
diff --git a/pkgs/by-name/pu/pulumi/plugins.nix b/pkgs/by-name/pu/pulumi/plugins.nix
new file mode 100644
index 000000000000..015dfd0db6f2
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins.nix
@@ -0,0 +1,16 @@
+{ callPackage }:
+let
+  mkPulumiPackage = callPackage ./extra/mk-pulumi-package.nix { };
+  callPackage' = p: args: callPackage p (args // { inherit mkPulumiPackage; });
+in
+{
+  pulumi-aws-native = callPackage' ./plugins/pulumi-aws-native.nix { };
+  pulumi-azure-native = callPackage' ./plugins/pulumi-azure-native.nix { };
+  pulumi-command = callPackage' ./plugins/pulumi-command.nix { };
+  pulumi-hcloud = callPackage' ./plugins/pulumi-hcloud.nix { };
+  pulumi-language-go = callPackage ./plugins/pulumi-language-go.nix { };
+  pulumi-language-nodejs = callPackage ./plugins/pulumi-language-nodejs.nix { };
+  pulumi-language-python = callPackage ./plugins/pulumi-language-python.nix { };
+  pulumi-random = callPackage' ./plugins/pulumi-random.nix { };
+  pulumi-yandex-unofficial = callPackage' ./plugins/pulumi-yandex-unofficial.nix { };
+}
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native.nix
new file mode 100644
index 000000000000..af57f166b702
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  mkPulumiPackage,
+}:
+mkPulumiPackage rec {
+  owner = "pulumi";
+  repo = "pulumi-aws-native";
+  version = "0.38.0";
+  rev = "v${version}";
+  hash = "sha256-v7jNPCrjtfi9KYD4RhiphMIpV23g/CBV/sKPBkMulu0=";
+  vendorHash = "sha256-Yu9tNakwXWYdrjzI6/MFRzVBhJAEOjsmq9iBAQlR0AI=";
+  cmdGen = "pulumi-gen-aws-native";
+  cmdRes = "pulumi-resource-aws-native";
+  extraLdflags = [
+    "-X github.com/pulumi/${repo}/provider/pkg/version.Version=v${version}"
+  ];
+
+  fetchSubmodules = true;
+  postConfigure = ''
+    pushd ..
+
+    ${cmdGen} schema aws-cloudformation-schema ${version}
+
+    popd
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = with lib; {
+    description = "Native AWS Pulumi Provider";
+    mainProgram = "pulumi-resource-aws-native";
+    homepage = "https://github.com/pulumi/pulumi-aws-native";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      veehaitch
+      trundle
+    ];
+  };
+}
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native.nix
new file mode 100644
index 000000000000..75356bff0221
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  mkPulumiPackage,
+}:
+mkPulumiPackage rec {
+  owner = "pulumi";
+  repo = "pulumi-azure-native";
+  version = "2.13.0";
+  rev = "v${version}";
+  hash = "sha256-YyJxACeXyY7hZkTbLXT/ASNWa1uv9h3cvPoItR183fU=";
+  vendorHash = "sha256-20wHbNE/fenxP9wgTSzAnx6b1UYlw4i1fi6SesTs0sc=";
+  cmdGen = "pulumi-gen-azure-native";
+  cmdRes = "pulumi-resource-azure-native";
+  extraLdflags = [
+    "-X github.com/pulumi/${repo}/v2/provider/pkg/version.Version=${version}"
+  ];
+  postConfigure = ''
+    pushd ..
+
+    chmod +w . provider/cmd/${cmdRes} sdk/
+    chmod -R +w reports/ versions/
+    mkdir bin
+    ${cmdGen} schema ${version}
+
+    cp bin/schema-full.json provider/cmd/${cmdRes}
+    cp bin/metadata-compact.json provider/cmd/${cmdRes}
+
+    popd
+
+    VERSION=v${version} go generate cmd/${cmdRes}/main.go
+  '';
+  fetchSubmodules = true;
+  __darwinAllowLocalNetworking = true;
+  meta = with lib; {
+    description = "Native Azure Pulumi Provider";
+    mainProgram = "pulumi-resource-azure-native";
+    homepage = "https://github.com/pulumi/pulumi-azure-native";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      veehaitch
+      trundle
+    ];
+  };
+}
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-command.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-command.nix
new file mode 100644
index 000000000000..30910187208b
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-command.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  mkPulumiPackage,
+}:
+mkPulumiPackage rec {
+  owner = "pulumi";
+  repo = "pulumi-command";
+  version = "0.9.0";
+  rev = "v${version}";
+  hash = "sha256-VnbtPhMyTZ4Oy+whOK6Itr2vqUagwZUODONL13fjMaU=";
+  vendorHash = "sha256-MBWDEVA29uzHD3B/iPe68ntGjMM1SCTDq/TL+NgMc6c=";
+  cmdGen = "pulumi-gen-command";
+  cmdRes = "pulumi-resource-command";
+  extraLdflags = [
+    "-X github.com/pulumi/${repo}/provider/pkg/version.Version=v${version}"
+  ];
+
+  postConfigure = ''
+    pushd ..
+
+    ${cmdGen} provider/cmd/pulumi-resource-command/schema.json --version ${version}
+
+    popd
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = with lib; {
+    description = "Pulumi provider to execute commands and scripts either locally or remotely as part of the Pulumi resource model";
+    mainProgram = "pulumi-resource-command";
+    homepage = "https://github.com/pulumi/pulumi-command";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      veehaitch
+      trundle
+    ];
+  };
+}
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud.nix
new file mode 100644
index 000000000000..c55187240826
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  mkPulumiPackage,
+}:
+mkPulumiPackage rec {
+  owner = "pulumi";
+  repo = "pulumi-hcloud";
+  version = "1.20.4";
+  rev = "v${version}";
+  hash = "sha256-m9MRXDTSC0K1raoH9gKPuxdwvUEnZ/ulp32xlY1Hsdo=";
+  vendorHash = "sha256-u3mxaOEXQod1MDFxo85YdOb6Bx/9G5uaa3ykhnmcqCg=";
+  cmdGen = "pulumi-tfgen-hcloud";
+  cmdRes = "pulumi-resource-hcloud";
+  extraLdflags = [
+    "-X=github.com/pulumi/${repo}/provider/pkg/version.Version=v${version}"
+  ];
+  __darwinAllowLocalNetworking = true;
+  meta = with lib; {
+    description = "Hetzner Cloud Pulumi resource package, providing multi-language access to Hetzner Cloud";
+    mainProgram = "pulumi-resource-hcloud";
+    homepage = "https://github.com/pulumi/pulumi-hcloud";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tie ];
+  };
+}
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-language-go.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-language-go.nix
new file mode 100644
index 000000000000..eb6094277569
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-language-go.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  pulumi,
+}:
+buildGoModule rec {
+  pname = "pulumi-language-go";
+  inherit (pulumi) version src;
+
+  sourceRoot = "${src.name}/sdk/go/pulumi-language-go";
+
+  vendorHash = "sha256-MqqkDuCAHsxyzcofufMSzf1TpntnMy+sNHhBY5vr+TE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/pulumi/pulumi/sdk/v3/go/common/version.Version=${version}"
+  ];
+
+  checkFlags = [
+    "-skip=^${
+      lib.concatStringsSep "$|^" [
+        "TestLanguage"
+        "TestPluginsAndDependencies_vendored"
+        "TestPluginsAndDependencies_subdir"
+        "TestPluginsAndDependencies_moduleMode"
+      ]
+    }$"
+  ];
+
+  meta = {
+    homepage = "https://www.pulumi.com/docs/iac/languages-sdks/go/";
+    description = "Language host for Pulumi programs written in Go";
+    license = lib.licenses.asl20;
+    mainProgram = "pulumi-language-go";
+    maintainers = with lib.maintainers; [
+      tie
+    ];
+  };
+}
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-language-nodejs.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-language-nodejs.nix
new file mode 100644
index 000000000000..835e46e43c9d
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-language-nodejs.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildGoModule,
+  pulumi,
+  bash,
+  nodejs,
+  python3,
+}:
+buildGoModule rec {
+  pname = "pulumi-language-nodejs";
+  inherit (pulumi) version src;
+
+  sourceRoot = "${src.name}/sdk/nodejs/cmd/pulumi-language-nodejs";
+
+  vendorHash = "sha256-Blhbjc9nNj2ZDKs6uO/IZ5RuFJJTkS2wJF/7Egc7VvA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/pulumi/pulumi/sdk/v3/go/common/version.Version=${version}"
+  ];
+
+  checkFlags = [
+    "-skip=^${
+      lib.concatStringsSep "$|^" [
+        "TestLanguage"
+        "TestGetProgramDependencies"
+      ]
+    }$"
+  ];
+
+  nativeCheckInputs = [
+    python3 # for TestNonblockingStdout
+    nodejs
+  ];
+
+  # For patchShebangsAuto (see scripts copied in postInstall).
+  buildInputs = [
+    bash
+  ];
+
+  postInstall = ''
+    cp -t "$out/bin" \
+      ../../dist/pulumi-resource-pulumi-nodejs \
+      ../../dist/pulumi-analyzer-policy
+  '';
+
+  meta = {
+    homepage = "https://www.pulumi.com/docs/iac/languages-sdks/javascript/";
+    description = "Language host for Pulumi programs written in TypeScript & JavaScript (Node.js)";
+    license = lib.licenses.asl20;
+    mainProgram = "pulumi-language-nodejs";
+    maintainers = with lib.maintainers; [
+      tie
+    ];
+  };
+}
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-language-python.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-language-python.nix
new file mode 100644
index 000000000000..45a346cd0bf3
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-language-python.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildGoModule,
+  pulumi,
+  bash,
+  python3,
+}:
+buildGoModule rec {
+  pname = "pulumi-language-python";
+  inherit (pulumi) version src;
+
+  sourceRoot = "${src.name}/sdk/python/cmd/pulumi-language-python";
+
+  vendorHash = "sha256-x3dWYM8/2cWWhTmfGEDdrGHntqIDObYwQicSHIXr1rw=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/pulumi/pulumi/sdk/v3/go/common/version.Version=${version}"
+  ];
+
+  checkFlags = [
+    "-skip=^${
+      lib.concatStringsSep "$|^" [
+        "TestLanguage"
+        "TestDeterminePulumiPackages"
+      ]
+    }$"
+  ];
+
+  nativeCheckInputs = [
+    python3
+  ];
+
+  # For patchShebangsAuto (see scripts copied in postInstall).
+  buildInputs = [
+    bash
+    python3
+  ];
+
+  postInstall = ''
+    cp -t "$out/bin" \
+      ../pulumi-language-python-exec \
+      ../../dist/pulumi-resource-pulumi-python \
+      ../../dist/pulumi-analyzer-policy-python
+  '';
+
+  meta = {
+    homepage = "https://www.pulumi.com/docs/iac/languages-sdks/python/";
+    description = "Language host for Pulumi programs written in Python";
+    license = lib.licenses.asl20;
+    mainProgram = "pulumi-language-python";
+    maintainers = with lib.maintainers; [
+      tie
+    ];
+  };
+}
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-random.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-random.nix
new file mode 100644
index 000000000000..63461ae13713
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-random.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  mkPulumiPackage,
+}:
+mkPulumiPackage rec {
+  owner = "pulumi";
+  repo = "pulumi-random";
+  version = "4.14.0";
+  rev = "v${version}";
+  hash = "sha256-1MR7zWNBDbAUoRed7IU80PQxeH18x95MKJKejW5m2Rs=";
+  vendorHash = "sha256-YDuF89F9+pxVq4TNe5l3JlbcqpnJwSTPAP4TwWTriWA=";
+  cmdGen = "pulumi-tfgen-random";
+  cmdRes = "pulumi-resource-random";
+  extraLdflags = [
+    "-X github.com/pulumi/${repo}/provider/v4/pkg/version.Version=v${version}"
+  ];
+  __darwinAllowLocalNetworking = true;
+  meta = with lib; {
+    description = "Pulumi provider that safely enables randomness for resources";
+    mainProgram = "pulumi-resource-random";
+    homepage = "https://github.com/pulumi/pulumi-random";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      veehaitch
+      trundle
+    ];
+  };
+}
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial.nix
new file mode 100644
index 000000000000..f74d82ec1268
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  mkPulumiPackage,
+}:
+# Note that we are not using https://github.com/pulumi/pulumi-yandex because
+# it has been archived in 2022.
+mkPulumiPackage rec {
+  owner = "Regrau";
+  repo = "pulumi-yandex";
+  version = "0.98.0";
+  rev = "v${version}";
+  hash = "sha256-Olwl4JNrJUiJaGha7ZT0Qb0+6hRKxOOy06eKMJfYf0I=";
+  vendorHash = "sha256-8mu0msSq59f5GZNo7YIGuNTYealGyEL9kwk0jCcSO68=";
+  cmdGen = "pulumi-tfgen-yandex";
+  cmdRes = "pulumi-resource-yandex";
+  extraLdflags = [
+    "-X github.com/regrau/${repo}/provider/pkg/version.Version=v${version}"
+  ];
+  __darwinAllowLocalNetworking = true;
+  env.GOWORK = "off";
+  meta = with lib; {
+    description = "Unofficial Yandex Cloud Resource Provider";
+    homepage = "https://github.com/Regrau/pulumi-yandex";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      tie
+      veehaitch
+      trundle
+    ];
+    mainProgram = cmdRes;
+  };
+}
diff --git a/pkgs/tools/admin/pulumi-packages/base.nix b/pkgs/tools/admin/pulumi-packages/base.nix
deleted file mode 100644
index 5c5e9c687469..000000000000
--- a/pkgs/tools/admin/pulumi-packages/base.nix
+++ /dev/null
@@ -1,137 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, python3Packages
-}:
-let
-  mkBasePackage =
-    { pname
-    , src
-    , version
-    , vendorHash
-    , cmd
-    , extraLdflags
-    , env
-    , ...
-    }@args: buildGoModule (rec {
-      inherit pname src vendorHash version env;
-
-      sourceRoot = "${src.name}/provider";
-
-      subPackages = [ "cmd/${cmd}" ];
-
-      doCheck = false;
-
-      ldflags = [
-        "-s"
-        "-w"
-      ] ++ extraLdflags;
-    } // args);
-
-  mkPythonPackage =
-    { meta
-    , pname
-    , src
-    , version
-    , ...
-    }: python3Packages.callPackage
-      ({ buildPythonPackage, pythonOlder, parver, pip, pulumi, semver, setuptools }:
-      buildPythonPackage {
-        inherit pname meta src version;
-        format = "pyproject";
-
-        disabled = pythonOlder "3.7";
-
-        sourceRoot = "${src.name}/sdk/python";
-
-        propagatedBuildInputs = [
-          parver
-          pulumi
-          semver
-          setuptools
-        ];
-
-        postPatch = ''
-          if [[ -e "pyproject.toml" ]]; then
-            sed -i \
-              -e 's/^  version = .*/  version = "${version}"/g' \
-              pyproject.toml
-          else
-            sed -i \
-               -e 's/^VERSION = .*/VERSION = "${version}"/g' \
-               -e 's/^PLUGIN_VERSION = .*/PLUGIN_VERSION = "${version}"/g' \
-               setup.py
-          fi
-        '';
-
-        # Auto-generated; upstream does not have any tests.
-        # Verify that the version substitution works
-        checkPhase = ''
-          runHook preCheck
-
-          ${pip}/bin/pip show "${pname}" | grep "Version: ${version}" > /dev/null \
-            || (echo "ERROR: Version substitution seems to be broken"; exit 1)
-
-          runHook postCheck
-        '';
-
-        pythonImportsCheck = [
-          (builtins.replaceStrings [ "-" ] [ "_" ] pname)
-        ];
-      })
-      { };
-in
-{ owner
-, repo
-, rev
-, version
-, hash
-, vendorHash
-, cmdGen
-, cmdRes
-, extraLdflags
-, env ? { }
-, meta
-, fetchSubmodules ? false
-, ...
-}@args:
-let
-  src = fetchFromGitHub {
-    name = "source-${repo}-${rev}";
-    inherit owner repo rev hash fetchSubmodules;
-  };
-
-  pulumi-gen = mkBasePackage rec {
-    inherit src version vendorHash extraLdflags env;
-
-    cmd = cmdGen;
-    pname = cmdGen;
-  };
-in
-mkBasePackage ({
-  inherit meta src version vendorHash extraLdflags env;
-
-  pname = repo;
-
-  nativeBuildInputs = [
-    pulumi-gen
-  ];
-
-  cmd = cmdRes;
-
-  postConfigure = ''
-    pushd ..
-
-    chmod +w sdk/
-    ${cmdGen} schema
-
-    popd
-
-    VERSION=v${version} go generate cmd/${cmdRes}/main.go
-  '';
-
-  passthru.sdks.python = mkPythonPackage {
-    inherit meta src version;
-
-    pname = repo;
-  };
-} // args)
diff --git a/pkgs/tools/admin/pulumi-packages/default.nix b/pkgs/tools/admin/pulumi-packages/default.nix
deleted file mode 100644
index f46dffbfdfe8..000000000000
--- a/pkgs/tools/admin/pulumi-packages/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ callPackage }:
-let
-  mkPulumiPackage = callPackage ./base.nix { };
-  callPackage' = p: args: callPackage p (args // { inherit mkPulumiPackage; });
-in
-{
-  pulumi-aws-native = callPackage' ./pulumi-aws-native.nix { };
-  pulumi-azure-native = callPackage' ./pulumi-azure-native.nix { };
-  pulumi-command = callPackage' ./pulumi-command.nix { };
-  pulumi-hcloud = callPackage' ./pulumi-hcloud.nix { };
-  pulumi-language-go = callPackage ./pulumi-language-go.nix { };
-  pulumi-language-nodejs = callPackage ./pulumi-language-nodejs.nix { };
-  pulumi-language-python = callPackage ./pulumi-language-python.nix { };
-  pulumi-random = callPackage' ./pulumi-random.nix { };
-  pulumi-yandex-unofficial = callPackage' ./pulumi-yandex-unofficial.nix { };
-}
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-aws-native.nix b/pkgs/tools/admin/pulumi-packages/pulumi-aws-native.nix
deleted file mode 100644
index af57f166b702..000000000000
--- a/pkgs/tools/admin/pulumi-packages/pulumi-aws-native.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  mkPulumiPackage,
-}:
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
-  ];
-
-  fetchSubmodules = true;
-  postConfigure = ''
-    pushd ..
-
-    ${cmdGen} schema aws-cloudformation-schema ${version}
-
-    popd
-  '';
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = with lib; {
-    description = "Native AWS Pulumi Provider";
-    mainProgram = "pulumi-resource-aws-native";
-    homepage = "https://github.com/pulumi/pulumi-aws-native";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      veehaitch
-      trundle
-    ];
-  };
-}
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-azure-native.nix b/pkgs/tools/admin/pulumi-packages/pulumi-azure-native.nix
deleted file mode 100644
index 75356bff0221..000000000000
--- a/pkgs/tools/admin/pulumi-packages/pulumi-azure-native.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  mkPulumiPackage,
-}:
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
-  ];
-  postConfigure = ''
-    pushd ..
-
-    chmod +w . provider/cmd/${cmdRes} sdk/
-    chmod -R +w reports/ versions/
-    mkdir bin
-    ${cmdGen} schema ${version}
-
-    cp bin/schema-full.json provider/cmd/${cmdRes}
-    cp bin/metadata-compact.json provider/cmd/${cmdRes}
-
-    popd
-
-    VERSION=v${version} go generate cmd/${cmdRes}/main.go
-  '';
-  fetchSubmodules = true;
-  __darwinAllowLocalNetworking = true;
-  meta = with lib; {
-    description = "Native Azure Pulumi Provider";
-    mainProgram = "pulumi-resource-azure-native";
-    homepage = "https://github.com/pulumi/pulumi-azure-native";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      veehaitch
-      trundle
-    ];
-  };
-}
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-command.nix b/pkgs/tools/admin/pulumi-packages/pulumi-command.nix
deleted file mode 100644
index 30910187208b..000000000000
--- a/pkgs/tools/admin/pulumi-packages/pulumi-command.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  mkPulumiPackage,
-}:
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
-  ];
-
-  postConfigure = ''
-    pushd ..
-
-    ${cmdGen} provider/cmd/pulumi-resource-command/schema.json --version ${version}
-
-    popd
-  '';
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = with lib; {
-    description = "Pulumi provider to execute commands and scripts either locally or remotely as part of the Pulumi resource model";
-    mainProgram = "pulumi-resource-command";
-    homepage = "https://github.com/pulumi/pulumi-command";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      veehaitch
-      trundle
-    ];
-  };
-}
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-hcloud.nix b/pkgs/tools/admin/pulumi-packages/pulumi-hcloud.nix
deleted file mode 100644
index c55187240826..000000000000
--- a/pkgs/tools/admin/pulumi-packages/pulumi-hcloud.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  mkPulumiPackage,
-}:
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
-  ];
-  __darwinAllowLocalNetworking = true;
-  meta = with lib; {
-    description = "Hetzner Cloud Pulumi resource package, providing multi-language access to Hetzner Cloud";
-    mainProgram = "pulumi-resource-hcloud";
-    homepage = "https://github.com/pulumi/pulumi-hcloud";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ tie ];
-  };
-}
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
deleted file mode 100644
index eb6094277569..000000000000
--- a/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  pulumi,
-}:
-buildGoModule rec {
-  pname = "pulumi-language-go";
-  inherit (pulumi) version src;
-
-  sourceRoot = "${src.name}/sdk/go/pulumi-language-go";
-
-  vendorHash = "sha256-MqqkDuCAHsxyzcofufMSzf1TpntnMy+sNHhBY5vr+TE=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/pulumi/pulumi/sdk/v3/go/common/version.Version=${version}"
-  ];
-
-  checkFlags = [
-    "-skip=^${
-      lib.concatStringsSep "$|^" [
-        "TestLanguage"
-        "TestPluginsAndDependencies_vendored"
-        "TestPluginsAndDependencies_subdir"
-        "TestPluginsAndDependencies_moduleMode"
-      ]
-    }$"
-  ];
-
-  meta = {
-    homepage = "https://www.pulumi.com/docs/iac/languages-sdks/go/";
-    description = "Language host for Pulumi programs written in Go";
-    license = lib.licenses.asl20;
-    mainProgram = "pulumi-language-go";
-    maintainers = with lib.maintainers; [
-      tie
-    ];
-  };
-}
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
deleted file mode 100644
index 835e46e43c9d..000000000000
--- a/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  pulumi,
-  bash,
-  nodejs,
-  python3,
-}:
-buildGoModule rec {
-  pname = "pulumi-language-nodejs";
-  inherit (pulumi) version src;
-
-  sourceRoot = "${src.name}/sdk/nodejs/cmd/pulumi-language-nodejs";
-
-  vendorHash = "sha256-Blhbjc9nNj2ZDKs6uO/IZ5RuFJJTkS2wJF/7Egc7VvA=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/pulumi/pulumi/sdk/v3/go/common/version.Version=${version}"
-  ];
-
-  checkFlags = [
-    "-skip=^${
-      lib.concatStringsSep "$|^" [
-        "TestLanguage"
-        "TestGetProgramDependencies"
-      ]
-    }$"
-  ];
-
-  nativeCheckInputs = [
-    python3 # for TestNonblockingStdout
-    nodejs
-  ];
-
-  # For patchShebangsAuto (see scripts copied in postInstall).
-  buildInputs = [
-    bash
-  ];
-
-  postInstall = ''
-    cp -t "$out/bin" \
-      ../../dist/pulumi-resource-pulumi-nodejs \
-      ../../dist/pulumi-analyzer-policy
-  '';
-
-  meta = {
-    homepage = "https://www.pulumi.com/docs/iac/languages-sdks/javascript/";
-    description = "Language host for Pulumi programs written in TypeScript & JavaScript (Node.js)";
-    license = lib.licenses.asl20;
-    mainProgram = "pulumi-language-nodejs";
-    maintainers = with lib.maintainers; [
-      tie
-    ];
-  };
-}
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix
deleted file mode 100644
index 45a346cd0bf3..000000000000
--- a/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  pulumi,
-  bash,
-  python3,
-}:
-buildGoModule rec {
-  pname = "pulumi-language-python";
-  inherit (pulumi) version src;
-
-  sourceRoot = "${src.name}/sdk/python/cmd/pulumi-language-python";
-
-  vendorHash = "sha256-x3dWYM8/2cWWhTmfGEDdrGHntqIDObYwQicSHIXr1rw=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/pulumi/pulumi/sdk/v3/go/common/version.Version=${version}"
-  ];
-
-  checkFlags = [
-    "-skip=^${
-      lib.concatStringsSep "$|^" [
-        "TestLanguage"
-        "TestDeterminePulumiPackages"
-      ]
-    }$"
-  ];
-
-  nativeCheckInputs = [
-    python3
-  ];
-
-  # For patchShebangsAuto (see scripts copied in postInstall).
-  buildInputs = [
-    bash
-    python3
-  ];
-
-  postInstall = ''
-    cp -t "$out/bin" \
-      ../pulumi-language-python-exec \
-      ../../dist/pulumi-resource-pulumi-python \
-      ../../dist/pulumi-analyzer-policy-python
-  '';
-
-  meta = {
-    homepage = "https://www.pulumi.com/docs/iac/languages-sdks/python/";
-    description = "Language host for Pulumi programs written in Python";
-    license = lib.licenses.asl20;
-    mainProgram = "pulumi-language-python";
-    maintainers = with lib.maintainers; [
-      tie
-    ];
-  };
-}
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-random.nix b/pkgs/tools/admin/pulumi-packages/pulumi-random.nix
deleted file mode 100644
index 63461ae13713..000000000000
--- a/pkgs/tools/admin/pulumi-packages/pulumi-random.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  mkPulumiPackage,
-}:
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
-  ];
-  __darwinAllowLocalNetworking = true;
-  meta = with lib; {
-    description = "Pulumi provider that safely enables randomness for resources";
-    mainProgram = "pulumi-resource-random";
-    homepage = "https://github.com/pulumi/pulumi-random";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      veehaitch
-      trundle
-    ];
-  };
-}
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix b/pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix
deleted file mode 100644
index f74d82ec1268..000000000000
--- a/pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  mkPulumiPackage,
-}:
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
-  ];
-  __darwinAllowLocalNetworking = true;
-  env.GOWORK = "off";
-  meta = with lib; {
-    description = "Unofficial Yandex Cloud Resource Provider";
-    homepage = "https://github.com/Regrau/pulumi-yandex";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      tie
-      veehaitch
-      trundle
-    ];
-    mainProgram = cmdRes;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69b69cea9e58..ecd69a09d0a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4511,9 +4511,7 @@ with pkgs;
 
   pipecontrol = libsForQt5.callPackage ../applications/audio/pipecontrol { };
 
-  pulumiPackages = recurseIntoAttrs (
-    callPackage ../tools/admin/pulumi-packages { }
-  );
+  pulumiPackages = recurseIntoAttrs pulumi.pkgs;
 
   pulumi-bin = callPackage ../tools/admin/pulumi-bin { };
 
