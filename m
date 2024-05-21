From: "gnuion" <16549839+gnuion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] chart-releaser: init at v1.6.1
Date: Tue, 21 May 2024 11:51:08 +0000
Message-ID: <313376.patch.935fff8f207c@nixpkgs.nixlore.dev>
In-Reply-To: <313376@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376/commits/935fff8f207ceb09e0d6c2eb1d3d30967c067e59
X-GitHub-Login: gnuion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chart-releaser/package.nix | 67 ++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ch/chart-releaser/package.nix

diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
new file mode 100644
index 000000000000..7a02967f6861
--- /dev/null
+++ b/pkgs/by-name/ch/chart-releaser/package.nix
@@ -0,0 +1,67 @@
+{ buildGoModule
+, coreutils
+, fetchFromGitHub
+, git
+, installShellFiles
+, kubernetes-helm
+, lib
+, makeWrapper
+}:
+
+buildGoModule rec {
+  pname = "chart-releaser";
+  version = "1.6.1";
+
+  # 0102fa30dd78df0d0f8093c4607e6080972ff82d
+
+  src = fetchFromGitHub {
+    owner = "helm";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-8+O9JErEB1Z/zlrWm975v5Qf0YG0lbPcjY5LlDKw8U4=";
+
+  };
+
+  # Don't run tests.
+  doCheck = false;
+  doInstallCheck = false;
+
+  vendorHash = "sha256-S/V1kTgD/cXaJNYpPPNjM9ya2zv6Bsy/YBn7I/1EjwI=";
+
+  postPatch = ''
+    substituteInPlace pkg/config/config.go \
+      --replace "\"/etc/ct\"," "\"$out/etc/ct\","
+  '';
+
+  # https://github.com/helm/chart-releaser/blob/fa01315c4668d4fca627a5afc67409e31b27305c/.goreleaser.yml#L37
+  ldflags = [
+    "-w"
+    "-s"
+    "-X github.com/helm/chart-releaser/v3/ct/cmd.Version=${version}"
+    "-X github.com/helm/chart-releaser/v3/ct/cmd.GitCommit=${src.rev}"
+    "-X github.com/helm/chart-releaser/v3/ct/cmd.BuildDate=19700101-00:00:00"
+  ];
+
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
+
+  postInstall = ''
+    installShellCompletion --cmd cr \
+      --bash <($out/bin/ct completion bash) \
+      --zsh <($out/bin/ct completion zsh) \
+      --fish <($out/bin/ct completion fish) \
+
+    wrapProgram $out/bin/cr --prefix PATH : ${lib.makeBinPath [
+      coreutils
+      git
+      kubernetes-helm
+    ]}
+  '';
+
+  meta = with lib; {
+    description = "Hosting Helm Charts via GitHub Pages and Releases";
+    homepage = "https://github.com/helm/chart-releaser";
+    license = licenses.asl20;
+    # maintainers = with maintainers; [ atkinschang ];
+    mainProgram = "cr";
+  };
+}
