From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openfga-cli: init at 0.3.0
Date: Thu, 21 Mar 2024 09:51:45 +0000
Message-ID: <297676.patch.be525d7b71f9@nixpkgs.nixlore.dev>
In-Reply-To: <297676@nixpkgs.nixlore.dev>
References: <297676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297676/commits/be525d7b71f93e97fd744e09ecf37c34ed91a940
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfga-cli/package.nix | 57 +++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/op/openfga-cli/package.nix

diff --git a/pkgs/by-name/op/openfga-cli/package.nix b/pkgs/by-name/op/openfga-cli/package.nix
new file mode 100644
index 000000000000..c2abbd410089
--- /dev/null
+++ b/pkgs/by-name/op/openfga-cli/package.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, testers
+, openfga-cli
+}:
+
+buildGoModule rec {
+  pname = "openfga-cli";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "openfga";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-bRDaUPWzCGRV824ncx6G/+kx66XRcLiui6h22qWDEYk=";
+  };
+
+  vendorHash = "sha256-WCFNO1mign4u0dnvGs7qQcXUFB29zC6bjRiPVXNC30M=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/openfga/cli/internal/build.Version=${version}"
+    "-X=github.com/openfga/cli/internal/build.Commit=${src.rev}"
+    "-X=github.com/openfga/cli/internal/build.Date="
+  ];
+
+  subPackages = [ "cmd/fga" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd fga \
+      --bash <($out/bin/fga completion bash) \
+      --fish <($out/bin/fga completion fish) \
+      --zsh <($out/bin/fga completion zsh)
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = openfga-cli;
+      version = src.rev;
+      command = "fga version";
+    };
+  };
+
+  meta = with lib; {
+    description = "A cross-platform CLI to interact with an OpenFGA server";
+    homepage = "https://github.com/openfga/cli";
+    changelog = "https://github.com/openfga/cli/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ gaelreyrol ];
+    mainProgram = "fga";
+  };
+}
