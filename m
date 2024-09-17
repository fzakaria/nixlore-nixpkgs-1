From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] jira-cli-go: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Tue, 17 Sep 2024 20:07:26 +0000
Message-ID: <342625.patch.6b6cffe125b3@nixpkgs.nixlore.dev>
In-Reply-To: <342625@nixpkgs.nixlore.dev>
References: <342625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342625/commits/6b6cffe125b35c5e39e5ef3287684c2efab07b8d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jira-cli-go/package.nix       | 74 +++++++++++++++++++
 .../development/tools/jira-cli-go/default.nix | 55 --------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 74 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/ji/jira-cli-go/package.nix
 delete mode 100644 pkgs/development/tools/jira-cli-go/default.nix

diff --git a/pkgs/by-name/ji/jira-cli-go/package.nix b/pkgs/by-name/ji/jira-cli-go/package.nix
new file mode 100644
index 000000000000..49b375ad0017
--- /dev/null
+++ b/pkgs/by-name/ji/jira-cli-go/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  jira-cli-go,
+  less,
+  more,
+  nix-update-script,
+  testers,
+}:
+
+buildGoModule rec {
+  pname = "jira-cli-go";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "ankitpokhrel";
+    repo = "jira-cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-edytj9hB8lDwy3qGSyLudu5G4DSRGKhD0vDoWz5eUgs=";
+  };
+
+  vendorHash = "sha256-DAdzbANqr0fa4uO8k/yJFoirgbZiKOQhOH8u8d+ncao=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ankitpokhrel/jira-cli/internal/version.GitCommit=${src.rev}"
+    "-X github.com/ankitpokhrel/jira-cli/internal/version.SourceDateEpoch=0"
+    "-X github.com/ankitpokhrel/jira-cli/internal/version.Version=${version}"
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd jira \
+      --bash <($out/bin/jira completion bash) \
+      --fish <($out/bin/jira completion fish) \
+      --zsh <($out/bin/jira completion zsh)
+
+    $out/bin/jira man --generate --output man
+    installManPage man/*
+  '';
+
+  nativeCheckInputs = [
+    less
+    more
+  ]; # Tests expect a pager in $PATH
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = jira-cli-go;
+      command = "jira version";
+      inherit version;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = with lib; {
+    description = "Feature-rich interactive Jira command line";
+    homepage = "https://github.com/ankitpokhrel/jira-cli";
+    changelog = "https://github.com/ankitpokhrel/jira-cli/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      bryanasdev000
+      anthonyroussel
+    ];
+    mainProgram = "jira";
+  };
+}
diff --git a/pkgs/development/tools/jira-cli-go/default.nix b/pkgs/development/tools/jira-cli-go/default.nix
deleted file mode 100644
index eab6becf61ff..000000000000
--- a/pkgs/development/tools/jira-cli-go/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, less, more, installShellFiles, testers, jira-cli-go, nix-update-script }:
-
-buildGoModule rec {
-  pname = "jira-cli-go";
-  version = "1.5.1";
-
-  src = fetchFromGitHub {
-    owner = "ankitpokhrel";
-    repo = "jira-cli";
-    rev = "v${version}";
-    hash = "sha256-edytj9hB8lDwy3qGSyLudu5G4DSRGKhD0vDoWz5eUgs=";
-  };
-
-  vendorHash = "sha256-DAdzbANqr0fa4uO8k/yJFoirgbZiKOQhOH8u8d+ncao=";
-
-  ldflags = [
-    "-s" "-w"
-    "-X github.com/ankitpokhrel/jira-cli/internal/version.GitCommit=${src.rev}"
-    "-X github.com/ankitpokhrel/jira-cli/internal/version.SourceDateEpoch=0"
-    "-X github.com/ankitpokhrel/jira-cli/internal/version.Version=${version}"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  nativeCheckInputs = [ less more ]; # Tests expect a pager in $PATH
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = jira-cli-go;
-      command = "jira version";
-      inherit version;
-    };
-    updateScript = nix-update-script { };
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd jira \
-      --bash <($out/bin/jira completion bash) \
-      --fish <($out/bin/jira completion fish) \
-      --zsh <($out/bin/jira completion zsh)
-
-    $out/bin/jira man --generate --output man
-    installManPage man/*
-  '';
-
-  meta = with lib; {
-    description = "Feature-rich interactive Jira command line";
-    homepage = "https://github.com/ankitpokhrel/jira-cli";
-    changelog = "https://github.com/ankitpokhrel/jira-cli/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bryanasdev000 anthonyroussel ];
-    mainProgram = "jira";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ce3bd6b76d1..64bac28c6214 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8918,8 +8918,6 @@ with pkgs;
     jdk_headless = jdk8_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   };
 
-  jira-cli-go = callPackage ../development/tools/jira-cli-go { };
-
   jirafeau = callPackage ../servers/web-apps/jirafeau { };
 
   jitterentropy = callPackage ../development/libraries/jitterentropy { };
