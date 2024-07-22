From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vcluster: move to by-name
Date: Mon, 22 Jul 2024 13:18:10 +0000
Message-ID: <329155.patch.f75dda59e7ac@nixpkgs.nixlore.dev>
In-Reply-To: <329155@nixpkgs.nixlore.dev>
References: <329155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329155/commits/f75dda59e7ac4d1ce8f6bb4e2571dace3590cf36
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/vcluster/default.nix   | 59 -------------------
 pkgs/by-name/vc/vcluster/package.nix          | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 59 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/vcluster/default.nix
 create mode 100644 pkgs/by-name/vc/vcluster/package.nix

diff --git a/pkgs/applications/networking/cluster/vcluster/default.nix b/pkgs/applications/networking/cluster/vcluster/default.nix
deleted file mode 100644
index 367956070f86..000000000000
--- a/pkgs/applications/networking/cluster/vcluster/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib, go, buildGoModule, fetchFromGitHub, installShellFiles, nix-update-script, testers, vcluster }:
-
-buildGoModule rec {
-  pname = "vcluster";
-  version = "0.19.7";
-
-  src = fetchFromGitHub {
-    owner = "loft-sh";
-    repo = "vcluster";
-    rev = "v${version}";
-    hash = "sha256-sO/kpbzoAy4ohmLZ3Q7+HzoC0NoK2y0qkJ6Ib8TlEns=";
-  };
-
-  vendorHash = null;
-
-  subPackages = [ "cmd/vclusterctl" ];
-
-  ldflags = [
-    "-s" "-w"
-    "-X main.version=${version}"
-    "-X main.goVersion=${lib.getVersion go}"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  # Test is disabled because e2e tests expect k8s.
-  doCheck = false;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    install -Dm755 "$GOPATH/bin/vclusterctl" -T $out/bin/vcluster
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    installShellCompletion --cmd vcluster \
-      --bash <($out/bin/vcluster completion bash) \
-      --fish <($out/bin/vcluster completion fish) \
-      --zsh <($out/bin/vcluster completion zsh)
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = vcluster;
-    command = "vcluster --version";
-  };
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    changelog = "https://github.com/loft-sh/vcluster/releases/tag/v${version}";
-    description = "Create fully functional virtual Kubernetes clusters";
-    downloadPage = "https://github.com/loft-sh/vcluster";
-    homepage = "https://www.vcluster.com/";
-    license = lib.licenses.asl20;
-    mainProgram = "vcluster";
-    maintainers = with lib.maintainers; [ berryp peterromfeldhk qjoly superherointj ];
-  };
-}
diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
new file mode 100644
index 000000000000..367956070f86
--- /dev/null
+++ b/pkgs/by-name/vc/vcluster/package.nix
@@ -0,0 +1,59 @@
+{ lib, go, buildGoModule, fetchFromGitHub, installShellFiles, nix-update-script, testers, vcluster }:
+
+buildGoModule rec {
+  pname = "vcluster";
+  version = "0.19.7";
+
+  src = fetchFromGitHub {
+    owner = "loft-sh";
+    repo = "vcluster";
+    rev = "v${version}";
+    hash = "sha256-sO/kpbzoAy4ohmLZ3Q7+HzoC0NoK2y0qkJ6Ib8TlEns=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "cmd/vclusterctl" ];
+
+  ldflags = [
+    "-s" "-w"
+    "-X main.version=${version}"
+    "-X main.goVersion=${lib.getVersion go}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # Test is disabled because e2e tests expect k8s.
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -Dm755 "$GOPATH/bin/vclusterctl" -T $out/bin/vcluster
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd vcluster \
+      --bash <($out/bin/vcluster completion bash) \
+      --fish <($out/bin/vcluster completion fish) \
+      --zsh <($out/bin/vcluster completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = vcluster;
+    command = "vcluster --version";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/loft-sh/vcluster/releases/tag/v${version}";
+    description = "Create fully functional virtual Kubernetes clusters";
+    downloadPage = "https://github.com/loft-sh/vcluster";
+    homepage = "https://www.vcluster.com/";
+    license = lib.licenses.asl20;
+    mainProgram = "vcluster";
+    maintainers = with lib.maintainers; [ berryp peterromfeldhk qjoly superherointj ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 343d36b57e36..ea1161992f7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39585,8 +39585,6 @@ with pkgs;
 
   tewi-font = callPackage ../data/fonts/tewi { };
 
-  vcluster = callPackage ../applications/networking/cluster/vcluster { };
-
   sshportal = callPackage ../servers/sshportal { };
 
   ssh-audit = callPackage ../tools/security/ssh-audit { };
