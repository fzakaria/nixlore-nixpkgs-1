From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulumiPackages.pulumi-yaml: init at 1.26.1
Date: Wed, 14 May 2025 04:33:47 +0000
Message-ID: <406932.patch.8b166823b1bd@nixpkgs.nixlore.dev>
In-Reply-To: <406932@nixpkgs.nixlore.dev>
References: <406932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406932/commits/8b166823b1bd5597bb2a07b3aaa3163e37794c2d
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pu/pulumi/plugins/pulumi-yaml/package.nix | 85 +++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-yaml/package.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-yaml/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-yaml/package.nix
new file mode 100644
index 000000000000..9d13faae0e3b
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-yaml/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  pulumi,
+  pulumi-go,
+  pulumi-random,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pulumi-yaml";
+  version = "1.26.1";
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-yaml";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q9IFB7KHurGT9f6Ri2AwwDDdZqGplvQQ0p7k4l6UQYw=";
+  };
+
+  vendorHash = "sha256-qhiD+fCMQLqmJsMbEC4xmXhayM2tv4cWmk6aSgJCjaU=";
+
+  subPackages = [
+    "cmd/pulumi-converter-yaml"
+    "cmd/pulumi-language-yaml"
+  ];
+
+  nativeCheckInputs = [
+    pulumi
+    pulumi-go
+    pulumi-random
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/pulumi/pulumi-yaml/pkg/version.Version=${finalAttrs.version}"
+  ];
+
+  preCheck = ''
+    unset subPackages
+
+    export PULUMI_SKIP_UPDATE_CHECK=true
+    export PULUMI_DISABLE_AUTOMATIC_PLUGIN_ACQUISITION=true
+
+    # Required for user.Current implementation with osusergo on Darwin.
+    export HOME=$TMPDIR USER=nixbld
+
+    # Expose pulumi-language-yaml program for the tests to use
+    export PATH=$PATH:"$GOPATH/bin"
+  '';
+
+  checkFlags = [
+    "-skip=^${
+      lib.concatStringsSep "$|^" [
+        # Requires pulumi-test-language program from the main pulumi repo (referenced as git submodule)
+        "TestLanguage"
+
+        # pulumi plugin install or depends on pulumi-aws plugin
+        "TestGenerateProgram"
+        "TestPluginDownloadURLUsed"
+        "TestRemoteComponent"
+        "TestRemoteComponentTagged"
+        "TestResourceOrderingWithDefaultProvider"
+
+        # Requires external schema files
+        "TestImportTemplate"
+        "TestGenerateExamples"
+      ]
+    }$"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://www.pulumi.com/docs/iac/languages-sdks/yaml/";
+    description = "Language host for Pulumi programs written in YAML";
+    changelog = "https://github.com/pulumi/pulumi-yaml/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "pulumi-language-yaml";
+    maintainers = with lib.maintainers; [ folliehiyuki ];
+  };
+})
