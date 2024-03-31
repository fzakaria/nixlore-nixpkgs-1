From: "averagebit" <averagebit@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sst: init at 0.0.246
Date: Sun, 31 Mar 2024 13:35:19 +0000
Message-ID: <300478.patch.e0e6cefba89a@nixpkgs.nixlore.dev>
In-Reply-To: <300478@nixpkgs.nixlore.dev>
References: <300478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300478/commits/e0e6cefba89a41f8524d30914d543bbe758bc2c5
X-GitHub-Login: averagebit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sst/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ss/sst/package.nix

diff --git a/pkgs/by-name/ss/sst/package.nix b/pkgs/by-name/ss/sst/package.nix
new file mode 100644
index 000000000000..2696e527db76
--- /dev/null
+++ b/pkgs/by-name/ss/sst/package.nix
@@ -0,0 +1,32 @@
+{ pkgs
+, lib
+, fetchFromGitHub
+, buildGoModule
+,
+}:
+buildGoModule rec {
+  pname = "sst";
+  version = "0.0.246";
+
+  src = fetchFromGitHub {
+    owner = "sst";
+    repo = "ion";
+    rev = "v${version}";
+    hash = "sha256-tCAi2v/W5UF+YIkOkzTkIFsmhsI0KR0MNaumHBZ6TaE=";
+  };
+
+  vendorHash = "sha256-F/6VawWgBjpNcjRT2rbf/01Dc5Xzd6KrUD3kFPVUVCQ=";
+
+  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
+
+  CGO_ENABLED = 0;
+
+  meta = with lib; {
+    homepage = "https://github.com/sst/ion";
+    description = "Ion is a new engine for deploying SST apps. It uses Pulumi and Terraform, as opposed to CDK and CloudFormation..";
+    mainProgram = "sst";
+    maintainers = with maintainers; [ averagebit ];
+    sourceProvenance = with sourceTypes; [ fromSource ];
+    license = licenses.mit;
+  };
+}
