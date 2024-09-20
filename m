From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harbor-cli: init at 0.0.1
Date: Fri, 20 Sep 2024 05:01:40 +0000
Message-ID: <343180.patch.ec537c2c0306@nixpkgs.nixlore.dev>
In-Reply-To: <343180@nixpkgs.nixlore.dev>
References: <343180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343180/commits/ec537c2c0306edd5e59d8ddd1910a51aff0f33f2
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harbor-cli/package.nix | 52 ++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ha/harbor-cli/package.nix

diff --git a/pkgs/by-name/ha/harbor-cli/package.nix b/pkgs/by-name/ha/harbor-cli/package.nix
new file mode 100644
index 000000000000..c47f50ecc2aa
--- /dev/null
+++ b/pkgs/by-name/ha/harbor-cli/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  harbor-cli,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "harbor-cli";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "goharbor";
+    repo = "harbor-cli";
+    rev = "v${version}";
+    hash = "sha256-WSADuhr6p8N0Oh1xIG7yItM6t0EWUiAkzNbdKsSc4WA=";
+  };
+
+  vendorHash = "sha256-UUD9/5+McR1t5oO4/6TSScT7hhSKM0OpBf94LVQG1Pw=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/goharbor/harbor-cli/cmd/harbor/internal/version.Version=${version}"
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd harbor \
+      --bash <($out/bin/harbor completion bash) \
+      --fish <($out/bin/harbor completion fish) \
+      --zsh <($out/bin/harbor completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = harbor-cli;
+    command = "harbor version";
+  };
+
+  meta = {
+    homepage = "https://github.com/goharbor/harbor-cli";
+    description = "Command-line tool facilitates seamless interaction with the Harbor container registry";
+    changelog = "https://github.com/goharbor/harbor-cli/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    mainProgram = "harbor";
+  };
+}
