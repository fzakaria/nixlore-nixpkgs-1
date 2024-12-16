From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-ec2-metadata-mock: init at 1.13.0
Date: Mon, 16 Dec 2024 20:43:12 +0000
Message-ID: <365690.patch.9a02ca1c76e6@nixpkgs.nixlore.dev>
In-Reply-To: <365690@nixpkgs.nixlore.dev>
References: <365690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365690/commits/9a02ca1c76e67805cdd780b0e45dff89c87b2fdf
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../am/amazon-ec2-metadata-mock/package.nix   | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix

diff --git a/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix b/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix
new file mode 100644
index 000000000000..e69614c4ee15
--- /dev/null
+++ b/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "amazon-ec2-metadata-mock";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "amazon-ec2-metadata-mock";
+    tag = "v${version}";
+    hash = "sha256-gqzROHfwhd3i1GWSp58dBKjS1EU7Xu0Fqbzv2PoLaF8=";
+  };
+
+  vendorHash = "sha256-Px4vhFW1mhXbBuPbxEpukmeLZewF7zooOXKxL8sEFLU=";
+
+  subPackages = [ "cmd/ec2-metadata-mock" ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgram = "${builtins.placeholder "out"}/bin/ec2-metadata-mock";
+
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Tool to simulate Amazon EC2 instance metadata";
+    homepage = "https://github.com/aws/amazon-ec2-metadata-mock";
+    license = lib.licenses.asl20;
+    mainProgram = "ec2-metadata-mock";
+    maintainers = with lib.maintainers; [ arianvp ];
+  };
+}
