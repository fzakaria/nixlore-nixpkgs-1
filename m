From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cirrus-cli: migrate to by-name
Date: Sun, 01 Sep 2024 10:30:03 +0000
Message-ID: <338776.patch.b12f10e5275d@nixpkgs.nixlore.dev>
In-Reply-To: <338776@nixpkgs.nixlore.dev>
References: <338776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338776/commits/b12f10e5275dd710eb2b938b7bee4e7c527cf27b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cirrus-cli/package.nix        | 43 +++++++++++++++++++
 .../cirrus-cli/default.nix                    | 43 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 43 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/ci/cirrus-cli/package.nix
 delete mode 100644 pkgs/development/tools/continuous-integration/cirrus-cli/default.nix

diff --git a/pkgs/by-name/ci/cirrus-cli/package.nix b/pkgs/by-name/ci/cirrus-cli/package.nix
new file mode 100644
index 000000000000..508dc9614d6e
--- /dev/null
+++ b/pkgs/by-name/ci/cirrus-cli/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "cirrus-cli";
+  version = "0.124.2";
+
+  src = fetchFromGitHub {
+    owner = "cirruslabs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-S57ApSuO3Mo/GpoaXx0dKOU3CfdQXmPM8AWi8fZ9MfY=";
+  };
+
+  vendorHash = "sha256-BbBwia47E6EtoEzO2c2fhjg6WHGHTnzl5VyVYxIMu6E=";
+
+  ldflags = [
+    "-X github.com/cirruslabs/cirrus-cli/internal/version.Version=v${version}"
+    "-X github.com/cirruslabs/cirrus-cli/internal/version.Commit=v${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = ''
+    installShellCompletion --cmd cirrus \
+      --bash <($out/bin/cirrus completion bash) \
+      --zsh <($out/bin/cirrus completion zsh) \
+      --fish <($out/bin/cirrus completion fish)
+  '';
+
+  # tests fail on read-only filesystem
+  doCheck = false;
+
+  meta = with lib; {
+    description = "CLI for executing Cirrus tasks locally and in any CI";
+    homepage = "https://github.com/cirruslabs/cirrus-cli";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ techknowlogick ];
+    mainProgram = "cirrus";
+  };
+}
diff --git a/pkgs/development/tools/continuous-integration/cirrus-cli/default.nix b/pkgs/development/tools/continuous-integration/cirrus-cli/default.nix
deleted file mode 100644
index 508dc9614d6e..000000000000
--- a/pkgs/development/tools/continuous-integration/cirrus-cli/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
-, installShellFiles
-}:
-
-buildGoModule rec {
-  pname = "cirrus-cli";
-  version = "0.124.2";
-
-  src = fetchFromGitHub {
-    owner = "cirruslabs";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-S57ApSuO3Mo/GpoaXx0dKOU3CfdQXmPM8AWi8fZ9MfY=";
-  };
-
-  vendorHash = "sha256-BbBwia47E6EtoEzO2c2fhjg6WHGHTnzl5VyVYxIMu6E=";
-
-  ldflags = [
-    "-X github.com/cirruslabs/cirrus-cli/internal/version.Version=v${version}"
-    "-X github.com/cirruslabs/cirrus-cli/internal/version.Commit=v${version}"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-  postInstall = ''
-    installShellCompletion --cmd cirrus \
-      --bash <($out/bin/cirrus completion bash) \
-      --zsh <($out/bin/cirrus completion zsh) \
-      --fish <($out/bin/cirrus completion fish)
-  '';
-
-  # tests fail on read-only filesystem
-  doCheck = false;
-
-  meta = with lib; {
-    description = "CLI for executing Cirrus tasks locally and in any CI";
-    homepage = "https://github.com/cirruslabs/cirrus-cli";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ techknowlogick ];
-    mainProgram = "cirrus";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1352af0af5c4..f06d6ae983eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6469,8 +6469,6 @@ with pkgs;
 
   circus = with python310Packages; toPythonApplication circus;
 
-  cirrus-cli = callPackage ../development/tools/continuous-integration/cirrus-cli { };
-
   cirrusgo = callPackage ../tools/security/cirrusgo { };
 
   inherit (callPackage ../applications/networking/remote/citrix-workspace { })
