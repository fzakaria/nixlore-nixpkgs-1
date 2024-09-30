From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: migrate packages maintained by ivankovnatsky to by-name
Date: Mon, 30 Sep 2024 13:40:03 +0000
Message-ID: <345512.patch.f3f69171dd34@nixpkgs.nixlore.dev>
In-Reply-To: <345512@nixpkgs.nixlore.dev>
References: <345512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345512/commits/f3f69171dd34b2cc74ddb893ceacaa31284222e6
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/eks-node-viewer/default.nix       | 37 -----------
 .../networking/cluster/krelay/default.nix     | 32 ---------
 .../networking/cluster/kubecolor/default.nix  | 50 --------------
 .../cluster/kubectl-images/default.nix        | 28 --------
 .../cluster/kubectl-ktop/default.nix          | 36 ----------
 .../cluster/kubectl-tree/default.nix          | 24 -------
 .../networking/cluster/pv-migrate/default.nix | 45 -------------
 .../networking/cluster/yor/default.nix        | 42 ------------
 .../networking/stc-cli/default.nix            | 24 -------
 pkgs/by-name/co/cobra-cli/package.nix         | 40 +++++++++++
 pkgs/by-name/ek/eks-node-viewer/package.nix   | 37 +++++++++++
 pkgs/by-name/gr/granted/package.nix           | 66 +++++++++++++++++++
 .../iam-policy-json-to-terraform/package.nix  | 23 +++++++
 pkgs/by-name/kr/krelay/package.nix            | 32 +++++++++
 pkgs/by-name/ku/kubecolor/package.nix         | 50 ++++++++++++++
 pkgs/by-name/ku/kubectl-images/package.nix    | 28 ++++++++
 pkgs/by-name/ku/kubectl-ktop/package.nix      | 36 ++++++++++
 pkgs/by-name/ku/kubectl-tree/package.nix      | 24 +++++++
 pkgs/by-name/pv/pv-migrate/package.nix        | 45 +++++++++++++
 pkgs/by-name/st/stc-cli/package.nix           | 24 +++++++
 pkgs/by-name/sw/swaykbdd/package.nix          | 26 ++++++++
 pkgs/by-name/yo/yor/package.nix               | 42 ++++++++++++
 pkgs/development/tools/cobra-cli/default.nix  | 40 -----------
 pkgs/tools/admin/granted/default.nix          | 66 -------------------
 .../iam-policy-json-to-terraform/default.nix  | 23 -------
 pkgs/tools/wayland/swaykbdd/default.nix       | 26 --------
 pkgs/top-level/all-packages.nix               | 26 --------
 27 files changed, 473 insertions(+), 499 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/eks-node-viewer/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/krelay/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/kubecolor/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/kubectl-images/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/kubectl-ktop/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/kubectl-tree/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/pv-migrate/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/yor/default.nix
 delete mode 100644 pkgs/applications/networking/stc-cli/default.nix
 create mode 100644 pkgs/by-name/co/cobra-cli/package.nix
 create mode 100644 pkgs/by-name/ek/eks-node-viewer/package.nix
 create mode 100644 pkgs/by-name/gr/granted/package.nix
 create mode 100644 pkgs/by-name/ia/iam-policy-json-to-terraform/package.nix
 create mode 100644 pkgs/by-name/kr/krelay/package.nix
 create mode 100644 pkgs/by-name/ku/kubecolor/package.nix
 create mode 100644 pkgs/by-name/ku/kubectl-images/package.nix
 create mode 100644 pkgs/by-name/ku/kubectl-ktop/package.nix
 create mode 100644 pkgs/by-name/ku/kubectl-tree/package.nix
 create mode 100644 pkgs/by-name/pv/pv-migrate/package.nix
 create mode 100644 pkgs/by-name/st/stc-cli/package.nix
 create mode 100644 pkgs/by-name/sw/swaykbdd/package.nix
 create mode 100644 pkgs/by-name/yo/yor/package.nix
 delete mode 100644 pkgs/development/tools/cobra-cli/default.nix
 delete mode 100644 pkgs/tools/admin/granted/default.nix
 delete mode 100644 pkgs/tools/misc/iam-policy-json-to-terraform/default.nix
 delete mode 100644 pkgs/tools/wayland/swaykbdd/default.nix

diff --git a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
deleted file mode 100644
index 33c350b6bcb9..000000000000
--- a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, eks-node-viewer }:
-
-buildGoModule rec {
-  pname = "eks-node-viewer";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "awslabs";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-BK84hxbwZSJDO5WoyborJnVBS5pB69jTMU1csgiT0sw=";
-  };
-
-  vendorHash = "sha256-EJAL5jNftA/g5H6WUMBJ98EyRp7QJ1C53EKr6GRz71I=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=main.builtBy=nixpkgs"
-    "-X=main.commit=${src.rev}"
-    "-X=main.version=${version}"
-  ];
-
-  passthru.tests = {
-    version = testers.testVersion {
-      package = eks-node-viewer;
-    };
-  };
-
-  meta = with lib; {
-    description = "Tool to visualize dynamic node usage within a cluster";
-    homepage = "https://github.com/awslabs/eks-node-viewer";
-    changelog = "https://github.com/awslabs/eks-node-viewer/releases/tag/${src.rev}";
-    license = licenses.asl20;
-    maintainers = [ maintainers.ivankovnatsky ];
-  };
-}
diff --git a/pkgs/applications/networking/cluster/krelay/default.nix b/pkgs/applications/networking/cluster/krelay/default.nix
deleted file mode 100644
index fdf8e90c0477..000000000000
--- a/pkgs/applications/networking/cluster/krelay/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "krelay";
-  version = "0.1.2";
-
-  src = fetchFromGitHub {
-    owner = "knight42";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-TonkGh4j+xLGgSpspCedg6c2NpIZIzp5pv8VtWFssPk=";
-  };
-
-  vendorHash = "sha256-Qz3q/503A5QmsgEaDqChxS2tcUEJGmeT6YE6R3LBbcY=";
-
-  subPackages = [ "cmd/client" ];
-
-  ldflags = [ "-s" "-w" "-X github.com/knight42/krelay/pkg/constants.ClientVersion=${version}" ];
-
-  postInstall = ''
-    mv $out/bin/client $out/bin/kubectl-relay
-  '';
-
-  meta = with lib; {
-    description = "Drop-in replacement for `kubectl port-forward` with some enhanced features";
-    homepage = "https://github.com/knight42/krelay";
-    changelog = "https://github.com/knight42/krelay/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ivankovnatsky ];
-    mainProgram = "kubectl-relay";
-  };
-}
diff --git a/pkgs/applications/networking/cluster/kubecolor/default.nix b/pkgs/applications/networking/cluster/kubecolor/default.nix
deleted file mode 100644
index f51d0a8a6af1..000000000000
--- a/pkgs/applications/networking/cluster/kubecolor/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, kubectl, installShellFiles }:
-
-buildGoModule rec {
-  pname = "kubecolor";
-  version = "0.4.0";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-jOFeTAfV7X8+z+DBOBOFVcspxZ8QssKFWRGK9HnqBO0=";
-  };
-
-  vendorHash = "sha256-b99HAM1vsncq9Q5XJiHZHyv7bjQs6GGyNAMONmGpxms=";
-
-  ldflags = [ "-s" "-w" "-X main.Version=${version}" ];
-
-  subPackages = [
-    "."
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # kubecolor re-uses the completions of kubectl for its own executable
-
-    installShellCompletion --cmd kubecolor \
-      --bash <(${lib.getExe kubectl} completion bash) \
-      --fish <(${lib.getExe kubectl} completion fish) \
-      --zsh <(${lib.getExe kubectl} completion zsh)
-
-    # https://kubecolor.github.io/setup/shells/bash/
-    echo 'complete -o default -F __start_kubectl kubecolor' >> $out/share/bash-completion/completions/kubecolor.bash
-
-    # https://kubecolor.github.io/setup/shells/fish/
-    echo -e 'function kubecolor --wraps kubectl\n  command kubecolor $argv\nend' >> $out/share/fish/vendor_completions.d/kubecolor.fish
-
-    # https://kubecolor.github.io/setup/shells/zsh/
-    echo 'compdef kubecolor=kubectl' >> $out/share/zsh/site-functions/_kubecolor
-  '';
-
-  meta = with lib; {
-    description = "Colorizes kubectl output";
-    mainProgram = "kubecolor";
-    homepage = "https://github.com/kubecolor/kubecolor";
-    changelog = "https://github.com/kubecolor/kubecolor/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ivankovnatsky SuperSandro2000 applejag ];
-  };
-}
diff --git a/pkgs/applications/networking/cluster/kubectl-images/default.nix b/pkgs/applications/networking/cluster/kubectl-images/default.nix
deleted file mode 100644
index c6d39351612b..000000000000
--- a/pkgs/applications/networking/cluster/kubectl-images/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "kubectl-images";
-  version = "0.6.3";
-
-  src = fetchFromGitHub {
-    owner = "chenjiandongx";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-FHfj2qRypqQA0Vj9Hq7wuYd0xmpD+IZj3MkwKljQio0=";
-  };
-
-  vendorHash = "sha256-8zV2iZ10H5X6fkRqElfc7lOf3FhmDzR2lb3Jgyhjyio=";
-
-  postInstall = ''
-    mv $out/bin/cmd $out/bin/kubectl-images
-  '';
-
-  meta = with lib; {
-    description = "Show container images used in the cluster";
-    mainProgram = "kubectl-images";
-    homepage = "https://github.com/chenjiandongx/kubectl-images";
-    changelog = "https://github.com/chenjiandongx/kubectl-images/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = [ maintainers.ivankovnatsky ];
-  };
-}
diff --git a/pkgs/applications/networking/cluster/kubectl-ktop/default.nix b/pkgs/applications/networking/cluster/kubectl-ktop/default.nix
deleted file mode 100644
index eda9ee79f1f0..000000000000
--- a/pkgs/applications/networking/cluster/kubectl-ktop/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "kubectl-ktop";
-  version = "0.3.7";
-
-  src = fetchFromGitHub {
-    owner = "vladimirvivien";
-    repo = "ktop";
-    rev = "v${version}";
-    sha256 = "sha256-oxyEkDY53HjBgjWRajlcg+8Kx092lyLkPgOJleioO7o=";
-  };
-
-  vendorHash = "sha256-MLIcTHWo7lsqtAqH8naSvpS013t8KBVPRbch+CfeUNk=";
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/vladimirvivien/ktop/buildinfo.Version=v${version}"
-    "-X github.com/vladimirvivien/ktop/buildinfo.GitSHA=${src.rev}"
-  ];
-
-  postInstall = ''
-    ln -s $out/bin/ktop $out/bin/kubectl-ktop
-  '';
-
-  meta = with lib; {
-    description = "Top-like tool for your Kubernetes clusters";
-    homepage = "https://github.com/vladimirvivien/ktop";
-    changelog = "https://github.com/vladimirvivien/ktop/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = [ maintainers.ivankovnatsky ];
-  };
-}
diff --git a/pkgs/applications/networking/cluster/kubectl-tree/default.nix b/pkgs/applications/networking/cluster/kubectl-tree/default.nix
deleted file mode 100644
index 62d4553b881d..000000000000
--- a/pkgs/applications/networking/cluster/kubectl-tree/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "kubectl-tree";
-  version = "0.4.3";
-
-  src = fetchFromGitHub {
-    owner = "ahmetb";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-J4/fiTECcTE0N2E+MPrQKE9Msvvm8DLdvLbnDUnUo74=";
-  };
-
-  vendorHash = "sha256-iblEfpYOvTjd3YXQ3Mmj5XckivHoXf4336H+F7NEfBA=";
-
-  meta = with lib; {
-    description = "kubectl plugin to browse Kubernetes object hierarchies as a tree";
-    mainProgram = "kubectl-tree";
-    homepage = "https://github.com/ahmetb/kubectl-tree";
-    changelog = "https://github.com/ahmetb/kubectl-tree/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = [ maintainers.ivankovnatsky ];
-  };
-}
diff --git a/pkgs/applications/networking/cluster/pv-migrate/default.nix b/pkgs/applications/networking/cluster/pv-migrate/default.nix
deleted file mode 100644
index ebb00206586d..000000000000
--- a/pkgs/applications/networking/cluster/pv-migrate/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
-
-buildGoModule rec {
-  pname = "pv-migrate";
-  version = "2.0.1";
-
-  src = fetchFromGitHub {
-    owner = "utkuozdemir";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-QD/yacQOII1AS9VHB/2cTgoxLioyKYoROSizkHooX9w=";
-  };
-
-  subPackages = [ "cmd/pv-migrate" ];
-
-  vendorHash = "sha256-NXL7LaGSfiJW9lQrZyh5Iw1QvQ9T8omfafADm4PlGik=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=v${version}"
-    "-X main.commit=${src.rev}"
-    "-X main.date=1970-01-01-00:00:01"
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  postInstall = ''
-    installShellCompletion --cmd pv-migrate \
-      --bash <($out/bin/pv-migrate completion bash) \
-      --fish <($out/bin/pv-migrate completion fish) \
-      --zsh <($out/bin/pv-migrate completion zsh)
-  '';
-
-  meta = with lib; {
-    description = "CLI tool to easily migrate Kubernetes persistent volumes";
-    mainProgram = "pv-migrate";
-    homepage = "https://github.com/utkuozdemir/pv-migrate";
-    changelog = "https://github.com/utkuozdemir/pv-migrate/releases/tag/${version}";
-    license = licenses.afl20;
-    maintainers = with lib.maintainers; [ ivankovnatsky qjoly ];
-  };
-}
diff --git a/pkgs/applications/networking/cluster/yor/default.nix b/pkgs/applications/networking/cluster/yor/default.nix
deleted file mode 100644
index 27e875c76c31..000000000000
--- a/pkgs/applications/networking/cluster/yor/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, lib
-}:
-
-buildGoModule rec {
-  pname = "yor";
-  version = "0.1.199";
-
-  src = fetchFromGitHub {
-    owner = "bridgecrewio";
-    repo = pname;
-    rev = version;
-    hash = "sha256-VQzaSWVf8n7/PHW4d0Vu1LBbPjB7EjvJrDp5w2fbl34=";
-  };
-
-  vendorHash = "sha256-uT/jGD4hDVes4h+mlSIT2p+C9TjxnUWsmKv9haPjjLc=";
-
-  doCheck = false;
-
-  # https://github.com/bridgecrewio/yor/blob/main/set-version.sh
-  preBuild = ''
-    cat << EOF > src/common/version.go
-    package common
-
-    const Version = "${version}"
-    EOF
-  '';
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = with lib; {
-    description = "Extensible auto-tagger for your IaC files. The ultimate way to link entities in the cloud back to the codified resource which created it";
-    homepage = "https://github.com/bridgecrewio/yor";
-    changelog = "https://github.com/bridgecrewio/yor/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = [ maintainers.ivankovnatsky ];
-  };
-}
diff --git a/pkgs/applications/networking/stc-cli/default.nix b/pkgs/applications/networking/stc-cli/default.nix
deleted file mode 100644
index 3528c48a18d1..000000000000
--- a/pkgs/applications/networking/stc-cli/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "stc";
-  version = "1.5";
-
-  src = fetchFromGitHub {
-    owner = "tenox7";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-Hv8md27LUB/d1MNqNEw7UX7r3tMYdguuGP3xOI2LWBk=";
-  };
-
-  vendorHash = "sha256-TnWCviLstm6kS34cNkrVGS9RZ21cVX/jmx8d+KytB0c=";
-
-  meta = with lib; {
-    description = "Syncthing CLI Tool";
-    homepage = "https://github.com/tenox7/stc";
-    changelog = "https://github.com/tenox7/stc/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = [ maintainers.ivankovnatsky ];
-    mainProgram = "stc";
-  };
-}
diff --git a/pkgs/by-name/co/cobra-cli/package.nix b/pkgs/by-name/co/cobra-cli/package.nix
new file mode 100644
index 000000000000..d94ef657d741
--- /dev/null
+++ b/pkgs/by-name/co/cobra-cli/package.nix
@@ -0,0 +1,40 @@
+{ lib, buildGoModule, fetchFromGitHub, makeWrapper, go }:
+
+buildGoModule rec {
+  pname = "cobra-cli";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "spf13";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-E0I/Pxw4biOv7aGVzGlQOFXnxkc+zZaEoX1JmyMh6UE=";
+  };
+
+  vendorHash = "sha256-vrtGPQzY+NImOGaSxV+Dvch+GNPfL9XfY4lfCHTGXwY=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  allowGoReference = true;
+
+  postPatch = ''
+    substituteInPlace "cmd/add_test.go" \
+      --replace "TestGoldenAddCmd" "SkipGoldenAddCmd"
+    substituteInPlace "cmd/init_test.go" \
+      --replace "TestGoldenInitCmd" "SkipGoldenInitCmd"
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/cobra-cli" \
+      --prefix PATH : ${go}/bin
+  '';
+
+  meta = with lib; {
+    description = "Cobra CLI tool to generate applications and commands";
+    mainProgram = "cobra-cli";
+    homepage = "https://github.com/spf13/cobra-cli/";
+    changelog = "https://github.com/spf13/cobra-cli/releases/tag/${version}";
+    license = licenses.afl20;
+    maintainers = [ maintainers.ivankovnatsky ];
+  };
+}
diff --git a/pkgs/by-name/ek/eks-node-viewer/package.nix b/pkgs/by-name/ek/eks-node-viewer/package.nix
new file mode 100644
index 000000000000..33c350b6bcb9
--- /dev/null
+++ b/pkgs/by-name/ek/eks-node-viewer/package.nix
@@ -0,0 +1,37 @@
+{ lib, buildGoModule, fetchFromGitHub, testers, eks-node-viewer }:
+
+buildGoModule rec {
+  pname = "eks-node-viewer";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "awslabs";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-BK84hxbwZSJDO5WoyborJnVBS5pB69jTMU1csgiT0sw=";
+  };
+
+  vendorHash = "sha256-EJAL5jNftA/g5H6WUMBJ98EyRp7QJ1C53EKr6GRz71I=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.builtBy=nixpkgs"
+    "-X=main.commit=${src.rev}"
+    "-X=main.version=${version}"
+  ];
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = eks-node-viewer;
+    };
+  };
+
+  meta = with lib; {
+    description = "Tool to visualize dynamic node usage within a cluster";
+    homepage = "https://github.com/awslabs/eks-node-viewer";
+    changelog = "https://github.com/awslabs/eks-node-viewer/releases/tag/${src.rev}";
+    license = licenses.asl20;
+    maintainers = [ maintainers.ivankovnatsky ];
+  };
+}
diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
new file mode 100644
index 000000000000..9c9454bf1779
--- /dev/null
+++ b/pkgs/by-name/gr/granted/package.nix
@@ -0,0 +1,66 @@
+{ bash
+, buildGoModule
+, fetchFromGitHub
+
+, withFish ? false
+, fish
+
+, lib
+, makeWrapper
+, xdg-utils
+}:
+
+buildGoModule rec {
+  pname = "granted";
+  version = "0.34.1";
+
+  src = fetchFromGitHub {
+    owner = "common-fate";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-iNGagF4+Lz73Ctvh8Qs90E+xvuGi7LWHV/VbjjqMqRY=";
+  };
+
+  vendorHash = "sha256-uKzs+plk1W2S7iPv2J1Mi1Ff88+82zrIXLy2eTzD/Hc=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/common-fate/granted/internal/build.Version=v${version}"
+    "-X github.com/common-fate/granted/internal/build.Commit=${src.rev}"
+    "-X github.com/common-fate/granted/internal/build.Date=1970-01-01-00:00:01"
+    "-X github.com/common-fate/granted/internal/build.BuiltBy=Nix"
+  ];
+
+  subPackages = [
+    "cmd/granted"
+  ];
+
+  postInstall = ''
+    ln -s $out/bin/granted $out/bin/assumego
+
+    # Install shell script
+    install -Dm755 $src/scripts/assume $out/bin/assume
+    substituteInPlace $out/bin/assume \
+      --replace /bin/bash ${bash}/bin/bash
+
+    wrapProgram $out/bin/assume \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+
+  '' + lib.optionalString withFish ''
+    # Install fish script
+    install -Dm755 $src/scripts/assume.fish $out/share/assume.fish
+    substituteInPlace $out/share/assume.fish \
+      --replace /bin/fish ${fish}/bin/fish
+  '';
+
+  meta = with lib; {
+    description = "Easiest way to access your cloud";
+    homepage = "https://github.com/common-fate/granted";
+    changelog = "https://github.com/common-fate/granted/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = [ maintainers.ivankovnatsky ];
+  };
+}
diff --git a/pkgs/by-name/ia/iam-policy-json-to-terraform/package.nix b/pkgs/by-name/ia/iam-policy-json-to-terraform/package.nix
new file mode 100644
index 000000000000..1c83bb6e3d99
--- /dev/null
+++ b/pkgs/by-name/ia/iam-policy-json-to-terraform/package.nix
@@ -0,0 +1,23 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "iam-policy-json-to-terraform";
+  version = "1.8.2";
+
+  src = fetchFromGitHub {
+    owner = "flosell";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-ovmWZpeHt1L8zNzG7+2BohteSjpYADMivi+AP0Vm8/E=";
+  };
+
+  vendorHash = "sha256-1WTc7peTJI3IvHJqznqRz29uQ2NG0CZpAAzlyYymZCQ=";
+
+  meta = with lib; {
+    description = "Small tool to convert an IAM Policy in JSON format into a Terraform aws_iam_policy_document";
+    homepage = "https://github.com/flosell/iam-policy-json-to-terraform";
+    changelog = "https://github.com/flosell/iam-policy-json-to-terraform/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = [ maintainers.ivankovnatsky ];
+  };
+}
diff --git a/pkgs/by-name/kr/krelay/package.nix b/pkgs/by-name/kr/krelay/package.nix
new file mode 100644
index 000000000000..fdf8e90c0477
--- /dev/null
+++ b/pkgs/by-name/kr/krelay/package.nix
@@ -0,0 +1,32 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "krelay";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "knight42";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-TonkGh4j+xLGgSpspCedg6c2NpIZIzp5pv8VtWFssPk=";
+  };
+
+  vendorHash = "sha256-Qz3q/503A5QmsgEaDqChxS2tcUEJGmeT6YE6R3LBbcY=";
+
+  subPackages = [ "cmd/client" ];
+
+  ldflags = [ "-s" "-w" "-X github.com/knight42/krelay/pkg/constants.ClientVersion=${version}" ];
+
+  postInstall = ''
+    mv $out/bin/client $out/bin/kubectl-relay
+  '';
+
+  meta = with lib; {
+    description = "Drop-in replacement for `kubectl port-forward` with some enhanced features";
+    homepage = "https://github.com/knight42/krelay";
+    changelog = "https://github.com/knight42/krelay/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ivankovnatsky ];
+    mainProgram = "kubectl-relay";
+  };
+}
diff --git a/pkgs/by-name/ku/kubecolor/package.nix b/pkgs/by-name/ku/kubecolor/package.nix
new file mode 100644
index 000000000000..f51d0a8a6af1
--- /dev/null
+++ b/pkgs/by-name/ku/kubecolor/package.nix
@@ -0,0 +1,50 @@
+{ lib, stdenv, buildGoModule, fetchFromGitHub, kubectl, installShellFiles }:
+
+buildGoModule rec {
+  pname = "kubecolor";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-jOFeTAfV7X8+z+DBOBOFVcspxZ8QssKFWRGK9HnqBO0=";
+  };
+
+  vendorHash = "sha256-b99HAM1vsncq9Q5XJiHZHyv7bjQs6GGyNAMONmGpxms=";
+
+  ldflags = [ "-s" "-w" "-X main.Version=${version}" ];
+
+  subPackages = [
+    "."
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # kubecolor re-uses the completions of kubectl for its own executable
+
+    installShellCompletion --cmd kubecolor \
+      --bash <(${lib.getExe kubectl} completion bash) \
+      --fish <(${lib.getExe kubectl} completion fish) \
+      --zsh <(${lib.getExe kubectl} completion zsh)
+
+    # https://kubecolor.github.io/setup/shells/bash/
+    echo 'complete -o default -F __start_kubectl kubecolor' >> $out/share/bash-completion/completions/kubecolor.bash
+
+    # https://kubecolor.github.io/setup/shells/fish/
+    echo -e 'function kubecolor --wraps kubectl\n  command kubecolor $argv\nend' >> $out/share/fish/vendor_completions.d/kubecolor.fish
+
+    # https://kubecolor.github.io/setup/shells/zsh/
+    echo 'compdef kubecolor=kubectl' >> $out/share/zsh/site-functions/_kubecolor
+  '';
+
+  meta = with lib; {
+    description = "Colorizes kubectl output";
+    mainProgram = "kubecolor";
+    homepage = "https://github.com/kubecolor/kubecolor";
+    changelog = "https://github.com/kubecolor/kubecolor/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ivankovnatsky SuperSandro2000 applejag ];
+  };
+}
diff --git a/pkgs/by-name/ku/kubectl-images/package.nix b/pkgs/by-name/ku/kubectl-images/package.nix
new file mode 100644
index 000000000000..c6d39351612b
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-images/package.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "kubectl-images";
+  version = "0.6.3";
+
+  src = fetchFromGitHub {
+    owner = "chenjiandongx";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-FHfj2qRypqQA0Vj9Hq7wuYd0xmpD+IZj3MkwKljQio0=";
+  };
+
+  vendorHash = "sha256-8zV2iZ10H5X6fkRqElfc7lOf3FhmDzR2lb3Jgyhjyio=";
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/kubectl-images
+  '';
+
+  meta = with lib; {
+    description = "Show container images used in the cluster";
+    mainProgram = "kubectl-images";
+    homepage = "https://github.com/chenjiandongx/kubectl-images";
+    changelog = "https://github.com/chenjiandongx/kubectl-images/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = [ maintainers.ivankovnatsky ];
+  };
+}
diff --git a/pkgs/by-name/ku/kubectl-ktop/package.nix b/pkgs/by-name/ku/kubectl-ktop/package.nix
new file mode 100644
index 000000000000..eda9ee79f1f0
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-ktop/package.nix
@@ -0,0 +1,36 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "kubectl-ktop";
+  version = "0.3.7";
+
+  src = fetchFromGitHub {
+    owner = "vladimirvivien";
+    repo = "ktop";
+    rev = "v${version}";
+    sha256 = "sha256-oxyEkDY53HjBgjWRajlcg+8Kx092lyLkPgOJleioO7o=";
+  };
+
+  vendorHash = "sha256-MLIcTHWo7lsqtAqH8naSvpS013t8KBVPRbch+CfeUNk=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/vladimirvivien/ktop/buildinfo.Version=v${version}"
+    "-X github.com/vladimirvivien/ktop/buildinfo.GitSHA=${src.rev}"
+  ];
+
+  postInstall = ''
+    ln -s $out/bin/ktop $out/bin/kubectl-ktop
+  '';
+
+  meta = with lib; {
+    description = "Top-like tool for your Kubernetes clusters";
+    homepage = "https://github.com/vladimirvivien/ktop";
+    changelog = "https://github.com/vladimirvivien/ktop/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = [ maintainers.ivankovnatsky ];
+  };
+}
diff --git a/pkgs/by-name/ku/kubectl-tree/package.nix b/pkgs/by-name/ku/kubectl-tree/package.nix
new file mode 100644
index 000000000000..62d4553b881d
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-tree/package.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "kubectl-tree";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "ahmetb";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-J4/fiTECcTE0N2E+MPrQKE9Msvvm8DLdvLbnDUnUo74=";
+  };
+
+  vendorHash = "sha256-iblEfpYOvTjd3YXQ3Mmj5XckivHoXf4336H+F7NEfBA=";
+
+  meta = with lib; {
+    description = "kubectl plugin to browse Kubernetes object hierarchies as a tree";
+    mainProgram = "kubectl-tree";
+    homepage = "https://github.com/ahmetb/kubectl-tree";
+    changelog = "https://github.com/ahmetb/kubectl-tree/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = [ maintainers.ivankovnatsky ];
+  };
+}
diff --git a/pkgs/by-name/pv/pv-migrate/package.nix b/pkgs/by-name/pv/pv-migrate/package.nix
new file mode 100644
index 000000000000..ebb00206586d
--- /dev/null
+++ b/pkgs/by-name/pv/pv-migrate/package.nix
@@ -0,0 +1,45 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "pv-migrate";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "utkuozdemir";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-QD/yacQOII1AS9VHB/2cTgoxLioyKYoROSizkHooX9w=";
+  };
+
+  subPackages = [ "cmd/pv-migrate" ];
+
+  vendorHash = "sha256-NXL7LaGSfiJW9lQrZyh5Iw1QvQ9T8omfafADm4PlGik=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+    "-X main.commit=${src.rev}"
+    "-X main.date=1970-01-01-00:00:01"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd pv-migrate \
+      --bash <($out/bin/pv-migrate completion bash) \
+      --fish <($out/bin/pv-migrate completion fish) \
+      --zsh <($out/bin/pv-migrate completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "CLI tool to easily migrate Kubernetes persistent volumes";
+    mainProgram = "pv-migrate";
+    homepage = "https://github.com/utkuozdemir/pv-migrate";
+    changelog = "https://github.com/utkuozdemir/pv-migrate/releases/tag/${version}";
+    license = licenses.afl20;
+    maintainers = with lib.maintainers; [ ivankovnatsky qjoly ];
+  };
+}
diff --git a/pkgs/by-name/st/stc-cli/package.nix b/pkgs/by-name/st/stc-cli/package.nix
new file mode 100644
index 000000000000..3528c48a18d1
--- /dev/null
+++ b/pkgs/by-name/st/stc-cli/package.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "stc";
+  version = "1.5";
+
+  src = fetchFromGitHub {
+    owner = "tenox7";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-Hv8md27LUB/d1MNqNEw7UX7r3tMYdguuGP3xOI2LWBk=";
+  };
+
+  vendorHash = "sha256-TnWCviLstm6kS34cNkrVGS9RZ21cVX/jmx8d+KytB0c=";
+
+  meta = with lib; {
+    description = "Syncthing CLI Tool";
+    homepage = "https://github.com/tenox7/stc";
+    changelog = "https://github.com/tenox7/stc/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = [ maintainers.ivankovnatsky ];
+    mainProgram = "stc";
+  };
+}
diff --git a/pkgs/by-name/sw/swaykbdd/package.nix b/pkgs/by-name/sw/swaykbdd/package.nix
new file mode 100644
index 000000000000..c4ab6098f21b
--- /dev/null
+++ b/pkgs/by-name/sw/swaykbdd/package.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, meson, ninja, json_c, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "swaykbdd";
+  version = "1.4";
+
+  src = fetchFromGitHub {
+    owner = "artemsen";
+    repo = "swaykbdd";
+    rev = "v${version}";
+    sha256 = "sha256-FtXmn5Lf0PhL99xGl/SHWNaE6vAMOF2Ok4xVJT2Bf/s=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ meson ninja pkg-config ];
+  buildInputs = [ json_c ];
+
+  meta = with lib; {
+    description = "Per-window keyboard layout for Sway";
+    homepage = "https://github.com/artemsen/swaykbdd";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ivankovnatsky ];
+    platforms = platforms.linux;
+    mainProgram = "swaykbdd";
+  };
+}
diff --git a/pkgs/by-name/yo/yor/package.nix b/pkgs/by-name/yo/yor/package.nix
new file mode 100644
index 000000000000..27e875c76c31
--- /dev/null
+++ b/pkgs/by-name/yo/yor/package.nix
@@ -0,0 +1,42 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+
+buildGoModule rec {
+  pname = "yor";
+  version = "0.1.199";
+
+  src = fetchFromGitHub {
+    owner = "bridgecrewio";
+    repo = pname;
+    rev = version;
+    hash = "sha256-VQzaSWVf8n7/PHW4d0Vu1LBbPjB7EjvJrDp5w2fbl34=";
+  };
+
+  vendorHash = "sha256-uT/jGD4hDVes4h+mlSIT2p+C9TjxnUWsmKv9haPjjLc=";
+
+  doCheck = false;
+
+  # https://github.com/bridgecrewio/yor/blob/main/set-version.sh
+  preBuild = ''
+    cat << EOF > src/common/version.go
+    package common
+
+    const Version = "${version}"
+    EOF
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = with lib; {
+    description = "Extensible auto-tagger for your IaC files. The ultimate way to link entities in the cloud back to the codified resource which created it";
+    homepage = "https://github.com/bridgecrewio/yor";
+    changelog = "https://github.com/bridgecrewio/yor/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = [ maintainers.ivankovnatsky ];
+  };
+}
diff --git a/pkgs/development/tools/cobra-cli/default.nix b/pkgs/development/tools/cobra-cli/default.nix
deleted file mode 100644
index d94ef657d741..000000000000
--- a/pkgs/development/tools/cobra-cli/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, makeWrapper, go }:
-
-buildGoModule rec {
-  pname = "cobra-cli";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "spf13";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-E0I/Pxw4biOv7aGVzGlQOFXnxkc+zZaEoX1JmyMh6UE=";
-  };
-
-  vendorHash = "sha256-vrtGPQzY+NImOGaSxV+Dvch+GNPfL9XfY4lfCHTGXwY=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  allowGoReference = true;
-
-  postPatch = ''
-    substituteInPlace "cmd/add_test.go" \
-      --replace "TestGoldenAddCmd" "SkipGoldenAddCmd"
-    substituteInPlace "cmd/init_test.go" \
-      --replace "TestGoldenInitCmd" "SkipGoldenInitCmd"
-  '';
-
-  postFixup = ''
-    wrapProgram "$out/bin/cobra-cli" \
-      --prefix PATH : ${go}/bin
-  '';
-
-  meta = with lib; {
-    description = "Cobra CLI tool to generate applications and commands";
-    mainProgram = "cobra-cli";
-    homepage = "https://github.com/spf13/cobra-cli/";
-    changelog = "https://github.com/spf13/cobra-cli/releases/tag/${version}";
-    license = licenses.afl20;
-    maintainers = [ maintainers.ivankovnatsky ];
-  };
-}
diff --git a/pkgs/tools/admin/granted/default.nix b/pkgs/tools/admin/granted/default.nix
deleted file mode 100644
index 9c9454bf1779..000000000000
--- a/pkgs/tools/admin/granted/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ bash
-, buildGoModule
-, fetchFromGitHub
-
-, withFish ? false
-, fish
-
-, lib
-, makeWrapper
-, xdg-utils
-}:
-
-buildGoModule rec {
-  pname = "granted";
-  version = "0.34.1";
-
-  src = fetchFromGitHub {
-    owner = "common-fate";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-iNGagF4+Lz73Ctvh8Qs90E+xvuGi7LWHV/VbjjqMqRY=";
-  };
-
-  vendorHash = "sha256-uKzs+plk1W2S7iPv2J1Mi1Ff88+82zrIXLy2eTzD/Hc=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/common-fate/granted/internal/build.Version=v${version}"
-    "-X github.com/common-fate/granted/internal/build.Commit=${src.rev}"
-    "-X github.com/common-fate/granted/internal/build.Date=1970-01-01-00:00:01"
-    "-X github.com/common-fate/granted/internal/build.BuiltBy=Nix"
-  ];
-
-  subPackages = [
-    "cmd/granted"
-  ];
-
-  postInstall = ''
-    ln -s $out/bin/granted $out/bin/assumego
-
-    # Install shell script
-    install -Dm755 $src/scripts/assume $out/bin/assume
-    substituteInPlace $out/bin/assume \
-      --replace /bin/bash ${bash}/bin/bash
-
-    wrapProgram $out/bin/assume \
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
-
-  '' + lib.optionalString withFish ''
-    # Install fish script
-    install -Dm755 $src/scripts/assume.fish $out/share/assume.fish
-    substituteInPlace $out/share/assume.fish \
-      --replace /bin/fish ${fish}/bin/fish
-  '';
-
-  meta = with lib; {
-    description = "Easiest way to access your cloud";
-    homepage = "https://github.com/common-fate/granted";
-    changelog = "https://github.com/common-fate/granted/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = [ maintainers.ivankovnatsky ];
-  };
-}
diff --git a/pkgs/tools/misc/iam-policy-json-to-terraform/default.nix b/pkgs/tools/misc/iam-policy-json-to-terraform/default.nix
deleted file mode 100644
index 1c83bb6e3d99..000000000000
--- a/pkgs/tools/misc/iam-policy-json-to-terraform/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "iam-policy-json-to-terraform";
-  version = "1.8.2";
-
-  src = fetchFromGitHub {
-    owner = "flosell";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-ovmWZpeHt1L8zNzG7+2BohteSjpYADMivi+AP0Vm8/E=";
-  };
-
-  vendorHash = "sha256-1WTc7peTJI3IvHJqznqRz29uQ2NG0CZpAAzlyYymZCQ=";
-
-  meta = with lib; {
-    description = "Small tool to convert an IAM Policy in JSON format into a Terraform aws_iam_policy_document";
-    homepage = "https://github.com/flosell/iam-policy-json-to-terraform";
-    changelog = "https://github.com/flosell/iam-policy-json-to-terraform/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = [ maintainers.ivankovnatsky ];
-  };
-}
diff --git a/pkgs/tools/wayland/swaykbdd/default.nix b/pkgs/tools/wayland/swaykbdd/default.nix
deleted file mode 100644
index c4ab6098f21b..000000000000
--- a/pkgs/tools/wayland/swaykbdd/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, json_c, pkg-config }:
-
-stdenv.mkDerivation rec {
-  pname = "swaykbdd";
-  version = "1.4";
-
-  src = fetchFromGitHub {
-    owner = "artemsen";
-    repo = "swaykbdd";
-    rev = "v${version}";
-    sha256 = "sha256-FtXmn5Lf0PhL99xGl/SHWNaE6vAMOF2Ok4xVJT2Bf/s=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [ meson ninja pkg-config ];
-  buildInputs = [ json_c ];
-
-  meta = with lib; {
-    description = "Per-window keyboard layout for Sway";
-    homepage = "https://github.com/artemsen/swaykbdd";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ivankovnatsky ];
-    platforms = platforms.linux;
-    mainProgram = "swaykbdd";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4077bd7c430c..59e6d50f258d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3175,8 +3175,6 @@ with pkgs;
 
   iamy = callPackage ../tools/admin/iamy { };
 
-  iam-policy-json-to-terraform = callPackage ../tools/misc/iam-policy-json-to-terraform { };
-
   azeret-mono = callPackage ../data/fonts/azeret-mono { };
 
   azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;
@@ -4454,8 +4452,6 @@ with pkgs;
     wlroots = wlroots_0_17;
   };
 
-  swaykbdd = callPackage ../tools/wayland/swaykbdd { };
-
   swayr = callPackage ../tools/wayland/swayr { };
 
   swayrbar = callPackage ../tools/wayland/swayrbar { };
@@ -5365,8 +5361,6 @@ with pkgs;
 
   krapslog = callPackage ../tools/misc/krapslog { };
 
-  krelay = callPackage ../applications/networking/cluster/krelay { };
-
   krill = callPackage ../servers/krill {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
@@ -7056,8 +7050,6 @@ with pkgs;
 
   driftctl = callPackage ../applications/networking/cluster/driftctl { };
 
-  eks-node-viewer = callPackage ../applications/networking/cluster/eks-node-viewer { };
-
   drill = callPackage ../tools/networking/drill {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
@@ -17456,8 +17448,6 @@ with pkgs;
 
   cmake-format = python3Packages.callPackage ../development/tools/cmake-format { };
 
-  cobra-cli = callPackage ../development/tools/cobra-cli { };
-
   cmake-language-server = python3Packages.callPackage ../development/tools/misc/cmake-language-server {
     inherit cmake cmake-format;
   };
@@ -20083,8 +20073,6 @@ with pkgs;
 
   pgweb = callPackage ../development/tools/database/pgweb { };
 
-  granted = callPackage ../tools/admin/granted { };
-
   grantlee = libsForQt5.callPackage ../development/libraries/grantlee { };
 
   gsasl = callPackage ../development/libraries/gsasl { };
@@ -30701,8 +30689,6 @@ with pkgs;
 
   kubeconform = callPackage ../applications/networking/cluster/kubeconform { };
 
-  kubecolor = callPackage ../applications/networking/cluster/kubecolor { };
-
   kubebuilder = callPackage ../applications/networking/cluster/kubebuilder { };
 
   kuttl = callPackage ../applications/networking/cluster/kuttl { };
@@ -30713,16 +30699,10 @@ with pkgs;
 
   kubectl-explore = callPackage ../applications/networking/cluster/kubectl-explore { };
 
-  kubectl-images = callPackage ../applications/networking/cluster/kubectl-images { };
-
   kubectl-klock = callPackage ../applications/networking/cluster/kubectl-klock { };
 
-  kubectl-ktop = callPackage ../applications/networking/cluster/kubectl-ktop { };
-
   kubectl-node-shell = callPackage ../applications/networking/cluster/kubectl-node-shell { };
 
-  kubectl-tree = callPackage ../applications/networking/cluster/kubectl-tree { };
-
   kubectl-view-allocations = callPackage ../applications/networking/cluster/kubectl-view-allocations {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
@@ -32949,8 +32929,6 @@ with pkgs;
     syncthing-discovery
     syncthing-relay;
 
-  stc-cli = callPackage ../applications/networking/stc-cli { };
-
   syncthingtray = kdePackages.callPackage ../applications/misc/syncthingtray {
     # renamed in KF5 -> KF6
     plasma-framework = kdePackages.libplasma;
@@ -38201,8 +38179,6 @@ with pkgs;
 
   jx = callPackage ../applications/networking/cluster/jx { };
 
-  pv-migrate = callPackage ../applications/networking/cluster/pv-migrate { };
-
   tagref = callPackage ../tools/misc/tagref { };
 
   tcat = callPackage ../tools/misc/tcat { };
@@ -38863,8 +38839,6 @@ with pkgs;
 
   webwormhole = callPackage ../tools/networking/webwormhole { };
 
-  yor = callPackage ../applications/networking/cluster/yor { };
-
   wifi-password = callPackage ../os-specific/darwin/wifi-password { };
 
   qubes-core-vchan-xen = callPackage ../applications/qubes/qubes-core-vchan-xen { };
