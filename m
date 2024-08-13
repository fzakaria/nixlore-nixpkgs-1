From: "Joseph Flinn" <joseph.s.flinn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openbao: init at 2.0.0
Date: Tue, 13 Aug 2024 22:06:42 +0000
Message-ID: <334485.patch.dd8885c36fb1@nixpkgs.nixlore.dev>
In-Reply-To: <334485@nixpkgs.nixlore.dev>
References: <334485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334485/commits/dd8885c36fb10edc6da80a1b3ab336017817bd85
X-GitHub-Login: joseph-flinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes - https://github.com/openbao/openbao/releases/tag/v2.0.0
Changelog - https://github.com/openbao/openbao/blob/main/CHANGELOG.md
---
 pkgs/by-name/op/openbao/package.nix | 83 +++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/op/openbao/package.nix

diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
new file mode 100644
index 000000000000..7550d51839ba
--- /dev/null
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -0,0 +1,83 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+  nixosTests,
+  makeWrapper,
+  gawk,
+  glibc,
+  testers,
+  openbao,
+}:
+
+buildGoModule rec {
+  pname = "openbao";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao";
+    rev = "v${version}";
+    hash = "sha256-2dylOra/XuAQMIeb05Lp2nqLxXhPmSK+4poSaZ0GzJs=";
+  };
+
+  vendorHash = "sha256-vdjoYw0VWNdMYJERFj2RAO63WbDShgeyNili5BFEPUk=";
+
+  proxyVendor = true;
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  tags = [
+    "openbao"
+    "bao"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/openbao/openbao/version.GitCommit=${src.rev}"
+  ];
+
+  postInstall =
+    ''
+      mv $out/bin/openbao $out/bin/bao
+      echo "complete -C $out/bin/bao bao" > bao.bash
+      installShellCompletion bao.bash
+    ''
+    + lib.optionalString stdenv.isLinux ''
+      wrapProgram $out/bin/bao \
+        --prefix PATH ${
+          lib.makeBinPath [
+            gawk
+            glibc
+          ]
+        }
+    '';
+
+  # TODO: Enable the NixOS tests after adding OpenBao as a NixOS service in an upcoming PR and
+  # adding NixOS tests
+  #
+  # passthru.tests = { inherit (nixosTests) vault vault-postgresql vault-dev vault-agent; };
+
+  passthru.tests.version = testers.testVersion {
+    package = openbao;
+    command = "HOME=$(mktemp -d) bao --version";
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    homepage = "https://www.openbao.org/";
+    description = "Open source, community-driven fork of Vault managed by the Linux Foundation";
+    changelog = "https://github.com/openbao/openbao/blob/v${version}/CHANGELOG.md";
+    license = licenses.mpl20;
+    mainProgram = "bao";
+    maintainers = with maintainers; [ joseph-flinn ];
+  };
+}
