From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepsource-cli: init at 0.8.6
Date: Wed, 03 Jul 2024 11:44:49 +0000
Message-ID: <324321.patch.4b2edfab7b86@nixpkgs.nixlore.dev>
In-Reply-To: <324321@nixpkgs.nixlore.dev>
References: <324321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324321/commits/4b2edfab7b86818eba9db41921608d03135e2a65
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deepsource-cli/package.nix | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/de/deepsource-cli/package.nix

diff --git a/pkgs/by-name/de/deepsource-cli/package.nix b/pkgs/by-name/de/deepsource-cli/package.nix
new file mode 100644
index 000000000000..421f4471f06a
--- /dev/null
+++ b/pkgs/by-name/de/deepsource-cli/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+
+, installShellFiles
+
+}:
+buildGoModule rec {
+  pname = "deepsource-cli";
+  version = "0.8.6";
+
+  src = fetchFromGitHub {
+    repo = "cli";
+    owner = "DeepSourceCorp";
+    rev = "v${version}";
+    hash = "sha256-6uNb4cQVerrlW/eUkjmlO1i1YKYX3qaVdo0i5cczt+I=";
+  };
+
+  vendorHash = "sha256-SsMq4ngq3sSOL28ysHTxTF4CT9sIcCIW7yIhBxIPrNs=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  excludedPackages = [
+    # This test expects some content to be copied and written to and from /tmp directory
+    "command/report/tests"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd deepsource \
+    --bash <($out/bin/deepsource completion bash) \
+    --fish <($out/bin/deepsource completion fish) \
+    --zsh <($out/bin/deepsource completion zsh)
+  '';
+
+
+  meta = with lib; {
+    homepage = "https://github.com/DeepSourceCorp/cli";
+    description = "Command line interface to DeepSource ";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ ByteSudoer ];
+    mainProgram = "deepsource";
+  };
+}
