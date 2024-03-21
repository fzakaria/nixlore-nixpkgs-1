From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openfga: init at 1.5.1
Date: Thu, 21 Mar 2024 09:51:44 +0000
Message-ID: <297676.patch.de6f774d1213@nixpkgs.nixlore.dev>
In-Reply-To: <297676@nixpkgs.nixlore.dev>
References: <297676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297676/commits/de6f774d1213a165ec4d727231c8c9ddb26a1723
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfga/package.nix | 59 +++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/op/openfga/package.nix

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
new file mode 100644
index 000000000000..46eeb76d6835
--- /dev/null
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, testers
+, openfga
+}:
+
+buildGoModule rec {
+  pname = "openfga";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "openfga";
+    repo = "openfga";
+    rev = "v${version}";
+    hash = "sha256-R/KW3TeVhQtlg16ShCsQhXXnzlFA2PoLbFIRQWWmkFM=";
+  };
+
+  vendorHash = "sha256-9stk91Ga5hTKXvLxBmmBf5ShtEEXxO+ZEAt8Nb5YPcA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/openfga/openfga/internal/build.Version=v${version}"
+    "-X=github.com/openfga/openfga/internal/build.Commit=${src.rev}"
+    "-X=github.com/openfga/openfga/internal/build.Date="
+    "-X=github.com/openfga/openfga/internal/build.ProjectName=${pname}"
+  ];
+
+
+  subPackages = [ "cmd/openfga" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd openfga \
+      --bash <($out/bin/openfga completion bash) \
+      --fish <($out/bin/openfga completion fish) \
+      --zsh <($out/bin/openfga completion zsh)
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = openfga;
+      version = src.rev;
+      command = "openfga version";
+    };
+  };
+
+  meta = with lib; {
+    description = "A high performance and flexible authorization/permission engine built for developers and inspired by Google Zanzibar";
+    homepage = "https://github.com/openfga/openfga";
+    changelog = "https://github.com/openfga/openfga/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ gaelreyrol ];
+    mainProgram = "openfga";
+  };
+}
