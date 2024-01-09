From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuleap-cli: init at 1.0.0
Date: Tue, 09 Jan 2024 10:55:27 +0000
Message-ID: <279794.patch.9b94259208ca@nixpkgs.nixlore.dev>
In-Reply-To: <279794@nixpkgs.nixlore.dev>
References: <279794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279794/commits/9b94259208cac33dfc546361427959e5d2c709f7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/csgroup-oss/tuleap-cli
---
 pkgs/by-name/tu/tuleap-cli/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/tu/tuleap-cli/package.nix

diff --git a/pkgs/by-name/tu/tuleap-cli/package.nix b/pkgs/by-name/tu/tuleap-cli/package.nix
new file mode 100644
index 000000000000..baa98eb53264
--- /dev/null
+++ b/pkgs/by-name/tu/tuleap-cli/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildGoModule
+, fetchFromGitLab
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "tuleap-cli";
+  version = "1.0.0";
+
+  src = fetchFromGitLab {
+    owner = "csgroup-oss";
+    repo = "tuleap-cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ZNAMhKszly2C+ljFGbP8xqUplQaxqaoArRJykuPNrkY=";
+  };
+
+  vendorHash = "sha256-T5GA9IqH3PPQV2b0uJq2O4Nzu82Q5y/LgKAVJV/XqC4=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd tuleap-cli \
+      --bash <($out/bin/tuleap-cli -s tuleap.example.com completion bash) \
+      --fish <($out/bin/tuleap-cli -s tuleap.example.com completion fish) \
+      --zsh <($out/bin/tuleap-cli -s tuleap.example.com completion zsh)
+  '';
+
+  meta = {
+    description = "Command-line interface for the Tuleap API";
+    homepage = "https://gitlab.com/csgroup-oss/tuleap-cli";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ lesuisse ];
+    mainProgram = "tuleap-cli";
+  };
+}
