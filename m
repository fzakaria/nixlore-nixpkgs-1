From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] pulumiPacakges.pulumi-converter-terraform: init at 1.2.4
Date: Sat, 29 Mar 2025 01:59:45 +0000
Message-ID: <394166.patch.f0ebbce9b333@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166/commits/f0ebbce9b333787e37840e37cff63c4b8211f5f9
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pulumi-converter-terraform/package.nix    | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-converter-terraform/package.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-converter-terraform/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-converter-terraform/package.nix
new file mode 100644
index 000000000000..5128dc934340
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-converter-terraform/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "pulumi-converter-terraform";
+  version = "1.2.4";
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-converter-terraform";
+    tag = "v${version}";
+    hash = "sha256-pqV5fIyiAm3TyyOs0LzxdeI6WEzqBsrtU4gQ2MCSRW8=";
+  };
+
+  vendorHash = "sha256-dCsb6qbbPXC3a+1iJ/RFykHlOpbpxZNxJtDE5VKWEzI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/pulumi/pulumi-converter-terraform/pkg/version.Version=${version}"
+  ];
+
+  checkFlags = [
+    "-skip=^${
+      lib.concatStringsSep "$|^" [
+        "TestTranslate"
+        "TestTranslateParameterized"
+      ]
+    }$"
+  ];
+
+  excludedPackages = [
+    "pkg/internal/shim"
+    "tests"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/pulumi/pulumi-converter-terraform";
+    description = "Convert Terraform projects to Pulumi programs written in your favourite languages";
+    license = lib.licenses.asl20;
+    mainProgram = "pulumi-converter-terraform";
+    maintainers = with lib.maintainers; [
+      tie
+    ];
+  };
+}
