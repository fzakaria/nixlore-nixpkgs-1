From: "mathis" <mathis.guilbaud@avisto.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kconf: refactor
Date: Mon, 30 Sep 2024 12:06:44 +0000
Message-ID: <345495.patch.84baefda97b8@nixpkgs.nixlore.dev>
In-Reply-To: <345495@nixpkgs.nixlore.dev>
References: <345495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345495/commits/84baefda97b8d9ca6e468bb8fcdc31238fc8b1bf
X-GitHub-Login: Sail0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kconf/default.nix      | 27 -----------
 pkgs/by-name/kc/kconf/package.nix             | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kconf/default.nix
 create mode 100644 pkgs/by-name/kc/kconf/package.nix

diff --git a/pkgs/applications/networking/cluster/kconf/default.nix b/pkgs/applications/networking/cluster/kconf/default.nix
deleted file mode 100644
index 2586b1a07faf..000000000000
--- a/pkgs/applications/networking/cluster/kconf/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "kconf";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "particledecay";
-    repo = "kconf";
-    rev = "v${version}";
-    sha256 = "sha256-bLyLXkXOZRFaplv5sY0TgFffvbA3RUwz6b+7h3MN7kA=";
-  };
-
-  vendorHash = "sha256-REguLiYlcC2Q6ao2oMl92/cznW+E8MO2UGhQKRXZ1vQ=";
-
-  ldflags = [
-      "-s" "-w" "-X github.com/particledecay/kconf/build.Version=${version}"
-  ];
-
-  meta = with lib; {
-    description = "Opinionated command line tool for managing multiple kubeconfigs";
-    mainProgram = "kconf";
-    homepage = "https://github.com/particledecay/kconf";
-    license = licenses.mit;
-    maintainers = with maintainers; [ thmzlt ];
-  };
-}
diff --git a/pkgs/by-name/kc/kconf/package.nix b/pkgs/by-name/kc/kconf/package.nix
new file mode 100644
index 000000000000..52ed756298ca
--- /dev/null
+++ b/pkgs/by-name/kc/kconf/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+}:
+buildGoModule rec {
+  pname = "kconf";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "particledecay";
+    repo = "kconf";
+    rev = "v${version}";
+    sha256 = "sha256-bLyLXkXOZRFaplv5sY0TgFffvbA3RUwz6b+7h3MN7kA=";
+  };
+
+  vendorHash = "sha256-REguLiYlcC2Q6ao2oMl92/cznW+E8MO2UGhQKRXZ1vQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/particledecay/kconf/build.Version=${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd kconf \
+      --bash <($out/bin/kconf completion bash) \
+      --fish <($out/bin/kconf completion fish) \
+      --zsh <($out/bin/kconf completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Opinionated command line tool for managing multiple kubeconfigs";
+    mainProgram = "kconf";
+    homepage = "https://github.com/particledecay/kconf";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      thmzlt
+      sailord
+      vinetos
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4077bd7c430c..4e054af0430e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30553,8 +30553,6 @@ with pkgs;
 
   k3sup = callPackage ../applications/networking/cluster/k3sup { };
 
-  kconf = callPackage ../applications/networking/cluster/kconf { };
-
   kail = callPackage ../tools/networking/kail {  };
 
   kapitonov-plugins-pack = callPackage ../applications/audio/kapitonov-plugins-pack { };
