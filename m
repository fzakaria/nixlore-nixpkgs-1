From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pulumiPackages: rename $f.nix to ${f%.nix}/package.nix
Date: Mon, 03 Mar 2025 17:03:51 +0000
Message-ID: <386789.patch.893eed259e93@nixpkgs.nixlore.dev>
In-Reply-To: <386789@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789/commits/893eed259e93a35a586b2a1fa0b1fcbdeb6cfdd3
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pu/pulumi/plugins/pulumi-aws-native.nix   | 39 -------------
 .../plugins/pulumi-aws-native/package.nix     | 39 +++++++++++++
 .../pu/pulumi/plugins/pulumi-azure-native.nix | 44 --------------
 .../plugins/pulumi-azure-native/package.nix   | 44 ++++++++++++++
 .../pu/pulumi/plugins/pulumi-command.nix      | 38 -------------
 .../pulumi/plugins/pulumi-command/package.nix | 38 +++++++++++++
 pkgs/by-name/pu/pulumi/plugins/pulumi-go.nix  | 40 -------------
 .../pu/pulumi/plugins/pulumi-go/package.nix   | 40 +++++++++++++
 .../pu/pulumi/plugins/pulumi-hcloud.nix       | 25 --------
 .../pulumi/plugins/pulumi-hcloud/package.nix  | 25 ++++++++
 .../pu/pulumi/plugins/pulumi-nodejs.nix       | 57 -------------------
 .../pulumi/plugins/pulumi-nodejs/package.nix  | 57 +++++++++++++++++++
 .../pu/pulumi/plugins/pulumi-python.nix       | 57 -------------------
 .../pulumi/plugins/pulumi-python/package.nix  | 57 +++++++++++++++++++
 .../pu/pulumi/plugins/pulumi-random.nix       | 28 ---------
 .../pulumi/plugins/pulumi-random/package.nix  | 28 +++++++++
 .../plugins/pulumi-yandex-unofficial.nix      | 32 -----------
 .../pulumi-yandex-unofficial/package.nix      | 32 +++++++++++
 18 files changed, 360 insertions(+), 360 deletions(-)
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-command.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-go.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud/package.nix
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-python.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-random.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native.nix
deleted file mode 100644
index af57f166b702..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix
new file mode 100644
index 000000000000..af57f166b702
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix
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
deleted file mode 100644
index 75356bff0221..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
new file mode 100644
index 000000000000..75356bff0221
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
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
deleted file mode 100644
index 30910187208b..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-command.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix
new file mode 100644
index 000000000000..30910187208b
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-go.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-go.nix
deleted file mode 100644
index a7371c0e6b67..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-go.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  pulumi,
-}:
-buildGoModule rec {
-  pname = "pulumi-go";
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
new file mode 100644
index 000000000000..a7371c0e6b67
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  pulumi,
+}:
+buildGoModule rec {
+  pname = "pulumi-go";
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud.nix
deleted file mode 100644
index c55187240826..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud/package.nix
new file mode 100644
index 000000000000..c55187240826
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-hcloud/package.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs.nix
deleted file mode 100644
index c3dd0f050239..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs.nix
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
-  pname = "pulumi-nodejs";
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
new file mode 100644
index 000000000000..c3dd0f050239
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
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
+  pname = "pulumi-nodejs";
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-python.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-python.nix
deleted file mode 100644
index 3d9a76c58681..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-python.nix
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
-  pname = "pulumi-python";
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
new file mode 100644
index 000000000000..3d9a76c58681
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildGoModule,
+  pulumi,
+  bash,
+  python3,
+}:
+buildGoModule rec {
+  pname = "pulumi-python";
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
deleted file mode 100644
index 63461ae13713..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-random.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix
new file mode 100644
index 000000000000..63461ae13713
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix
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
deleted file mode 100644
index f74d82ec1268..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix
new file mode 100644
index 000000000000..f74d82ec1268
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix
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
