From: "Fang-Pen Lin" <hello@fangpenlin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-provider-aws: init at 1.28.11
Date: Fri, 08 Dec 2023 22:18:06 +0000
Message-ID: <273001.patch.24d741035f6b@nixpkgs.nixlore.dev>
In-Reply-To: <273001@nixpkgs.nixlore.dev>
References: <273001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273001/commits/24d741035f6bfb863c4dfdd18c2713d0f8b5cfb6
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/cl/cloud-provider-aws/package.nix | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloud-provider-aws/package.nix

diff --git a/pkgs/by-name/cl/cloud-provider-aws/package.nix b/pkgs/by-name/cl/cloud-provider-aws/package.nix
new file mode 100644
index 000000000000..505da7b01b95
--- /dev/null
+++ b/pkgs/by-name/cl/cloud-provider-aws/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  ...
+}:
+buildGoModule rec {
+  pname = "cloud-provider-aws";
+  version = "1.28.11";
+
+  src = fetchFromGitHub {
+    owner = "kubernetes";
+    repo = "cloud-provider-aws";
+    tag = "v${version}";
+    hash = "sha256-wsbhJLkJyenc59wwCy+M0cpRqarO7UxLFS6dy6FDY/A=";
+  };
+
+  subPackages = [
+    "cmd/aws-cloud-controller-manager"
+    "cmd/ecr-credential-provider"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s -w -X k8s.io/component-base/version.gitVersion=v${version} -X main.gitVersion=v${version}"
+  ];
+
+  vendorHash = "sha256-ZZ28dx5QZLU4bOOgno0bfsFooa7fR/laIomjEKShKLQ=";
+
+  doCheck = false;
+
+  meta = {
+    description = "Kubernetes tools for AWS services, such as ECR Credential Provider or EBS CSI Driver";
+    homepage = "https://github.com/kubernetes/cloud-provider-aws/";
+    changelog = "https://github.com/kubernetes/cloud-provider-aws/blob/${src.rev}/docs/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ fangpen ];
+    license = lib.licenses.asl20;
+  };
+}
