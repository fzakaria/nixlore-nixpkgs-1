From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] pulumiPackages.pulumi-{go,nodejs,python}: rename from pulumi-language-{go,nodejs,python}
Date: Mon, 03 Mar 2025 17:03:48 +0000
Message-ID: <386789.patch.375e54f81ad4@nixpkgs.nixlore.dev>
In-Reply-To: <386789@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789/commits/375e54f81ad4ac5823240d7476ec6a88504615cb
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/plugins.nix            |  5 ++
 pkgs/by-name/pu/pulumi/plugins/pulumi-go.nix  | 40 +++++++++++++
 .../pu/pulumi/plugins/pulumi-language-go.nix  | 40 -------------
 .../pulumi/plugins/pulumi-language-nodejs.nix | 57 -------------------
 .../pulumi/plugins/pulumi-language-python.nix | 57 -------------------
 .../pu/pulumi/plugins/pulumi-nodejs.nix       | 57 +++++++++++++++++++
 .../pu/pulumi/plugins/pulumi-python.nix       | 57 +++++++++++++++++++
 .../python-modules/pulumi/default.nix         |  4 +-
 8 files changed, 161 insertions(+), 156 deletions(-)
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-go.nix
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-language-go.nix
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-language-nodejs.nix
 delete mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-language-python.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs.nix
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-python.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins.nix b/pkgs/by-name/pu/pulumi/plugins.nix
index fbac4a249770..a90ca04eab88 100644
--- a/pkgs/by-name/pu/pulumi/plugins.nix
+++ b/pkgs/by-name/pu/pulumi/plugins.nix
@@ -15,5 +15,10 @@ makeScopeWithSplicing' {
     lib.packagesFromDirectoryRecursive {
       inherit (self) callPackage;
       directory = ./plugins;
+    }
+    // lib.optionalAttrs config.allowAliases {
+      pulumi-language-go = lib.warnOnInstantiate "pulumi-language-go has been renamed to pulumi-go" self.pulumi-go;
+      pulumi-language-nodejs = lib.warnOnInstantiate "pulumi-language-nodejs has been renamed to pulumi-nodejs" self.pulumi-nodejs;
+      pulumi-language-python = lib.warnOnInstantiate "pulumi-language-python has been renamed to pulumi-python" self.pulumi-python;
     };
 }
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-go.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-go.nix
new file mode 100644
index 000000000000..a7371c0e6b67
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-go.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-language-go.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-language-go.nix
deleted file mode 100644
index eb6094277569..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-language-go.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-language-nodejs.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-language-nodejs.nix
deleted file mode 100644
index 835e46e43c9d..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-language-nodejs.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-language-python.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-language-python.nix
deleted file mode 100644
index 45a346cd0bf3..000000000000
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-language-python.nix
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
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs.nix
new file mode 100644
index 000000000000..c3dd0f050239
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs.nix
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
new file mode 100644
index 000000000000..3d9a76c58681
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-python.nix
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
diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
index 89ae0e6193d4..c05401d20f74 100644
--- a/pkgs/development/python-modules/pulumi/default.nix
+++ b/pkgs/development/python-modules/pulumi/default.nix
@@ -20,7 +20,7 @@
 }:
 let
   inherit (pkgs.pulumi) pname version src;
-  inherit (pulumiPackages) pulumi-language-python;
+  inherit (pulumiPackages) pulumi-python;
   sourceRoot = "${src.name}/sdk/python";
 in
 buildPythonPackage {
@@ -63,7 +63,7 @@ buildPythonPackage {
     pytest
     pytest-asyncio
     pytest-timeout
-    pulumi-language-python
+    pulumi-python
   ];
 
   # https://github.com/pulumi/pulumi/blob/0acaf8060640fdd892abccf1ce7435cd6aae69fe/sdk/python/scripts/test_fast.sh#L10-L11
