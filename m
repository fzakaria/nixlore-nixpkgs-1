From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flyctl: move to pkgs/by-name
Date: Fri, 25 Oct 2024 01:15:05 +0000
Message-ID: <351060.patch.4f2e5ffc7ca2@nixpkgs.nixlore.dev>
In-Reply-To: <351060@nixpkgs.nixlore.dev>
References: <351060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351060/commits/4f2e5ffc7ca2468d949b8472683d6dadd99094be
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fl/flyctl/disable-auto-update.patch       | 25 ++++++
 pkgs/by-name/fl/flyctl/package.nix            | 84 +++++++++++++++++++
 pkgs/development/web/flyctl/default.nix       | 70 ----------------
 .../web/flyctl/disable-auto-update.patch      | 25 ------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 109 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/fl/flyctl/disable-auto-update.patch
 create mode 100644 pkgs/by-name/fl/flyctl/package.nix
 delete mode 100644 pkgs/development/web/flyctl/default.nix
 delete mode 100644 pkgs/development/web/flyctl/disable-auto-update.patch

diff --git a/pkgs/by-name/fl/flyctl/disable-auto-update.patch b/pkgs/by-name/fl/flyctl/disable-auto-update.patch
new file mode 100644
index 000000000000..3fe6048871e4
--- /dev/null
+++ b/pkgs/by-name/fl/flyctl/disable-auto-update.patch
@@ -0,0 +1,25 @@
+From a46bc88829282032ab1d68ef6d67d25421ab8d32 Mon Sep 17 00:00:00 2001
+From: Gabriel Simmer <g@gmem.ca>
+Date: Fri, 21 Jul 2023 08:16:52 +0100
+Subject: [PATCH] Disable auto update
+
+---
+ internal/config/config.go | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/internal/config/config.go b/internal/config/config.go
+index 04583ca5..1b085b55 100644
+--- a/internal/config/config.go
++++ b/internal/config/config.go
+@@ -173,7 +173,7 @@ func (cfg *Config) applyFile(path string) (err error) {
+ 		SyntheticsAgent bool   `yaml:"synthetics_agent"`
+ 	}
+ 	w.SendMetrics = true
+-	w.AutoUpdate = true
++	w.AutoUpdate = false
+ 	w.SyntheticsAgent = true
+ 
+ 	if err = unmarshal(path, &w); err == nil {
+-- 
+2.45.2
+
diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
new file mode 100644
index 000000000000..a820d6ac8f3d
--- /dev/null
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  flyctl,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "flyctl";
+  version = "0.3.29";
+
+  src = fetchFromGitHub {
+    owner = "superfly";
+    repo = "flyctl";
+    rev = "v${version}";
+    hash = "sha256-gaDmgMJ87d8SosmXuO2arLS7w+3NBS8teKhdIRIXRnM=";
+  };
+
+  vendorHash = "sha256-0GfbHCKzBE8dlf2ZtUZN5L6ZJK2/Jhd9HNnkCNTAgtk=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/superfly/flyctl/internal/buildinfo.buildDate=1970-01-01T00:00:00Z"
+    "-X github.com/superfly/flyctl/internal/buildinfo.buildVersion=${version}"
+  ];
+  tags = [ "production" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  patches = [ ./disable-auto-update.patch ];
+
+  preBuild = ''
+    GOOS= GOARCH= CGO_ENABLED=0 go generate ./...
+  '';
+
+  preCheck = ''
+    HOME=$(mktemp -d)
+  '';
+
+  # We override checkPhase to be able to test ./... while using subPackages
+  checkPhase = ''
+    runHook preCheck
+    # We do not set trimpath for tests, in case they reference test assets
+    export GOFLAGS=''${GOFLAGS//-trimpath/}
+
+    buildGoDir test ./...
+
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd flyctl \
+      --bash <($out/bin/flyctl completion bash) \
+      --fish <($out/bin/flyctl completion fish) \
+      --zsh <($out/bin/flyctl completion zsh)
+    ln -s $out/bin/flyctl $out/bin/fly
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = flyctl;
+    command = "HOME=$(mktemp -d) flyctl version";
+    version = "v${flyctl.version}";
+  };
+
+  meta = {
+    description = "Command line tools for fly.io services";
+    downloadPage = "https://github.com/superfly/flyctl";
+    homepage = "https://fly.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      adtya
+      jsierles
+      techknowlogick
+      RaghavSood
+      teutat3s
+    ];
+    mainProgram = "flyctl";
+  };
+}
diff --git a/pkgs/development/web/flyctl/default.nix b/pkgs/development/web/flyctl/default.nix
deleted file mode 100644
index 312230df0f20..000000000000
--- a/pkgs/development/web/flyctl/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, flyctl, installShellFiles }:
-
-buildGoModule rec {
-  pname = "flyctl";
-  version = "0.3.29";
-
-  src = fetchFromGitHub {
-    owner = "superfly";
-    repo = "flyctl";
-    rev = "v${version}";
-    hash = "sha256-gaDmgMJ87d8SosmXuO2arLS7w+3NBS8teKhdIRIXRnM=";
-  };
-
-  vendorHash = "sha256-0GfbHCKzBE8dlf2ZtUZN5L6ZJK2/Jhd9HNnkCNTAgtk=";
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s" "-w"
-    "-X github.com/superfly/flyctl/internal/buildinfo.buildDate=1970-01-01T00:00:00Z"
-    "-X github.com/superfly/flyctl/internal/buildinfo.buildVersion=${version}"
-  ];
-  tags = ["production"];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  patches = [ ./disable-auto-update.patch ];
-
-  preBuild = ''
-    GOOS= GOARCH= CGO_ENABLED=0 go generate ./...
-  '';
-
-  preCheck = ''
-    HOME=$(mktemp -d)
-  '';
-
-  # We override checkPhase to be able to test ./... while using subPackages
-  checkPhase = ''
-    runHook preCheck
-    # We do not set trimpath for tests, in case they reference test assets
-    export GOFLAGS=''${GOFLAGS//-trimpath/}
-
-    buildGoDir test ./...
-
-    runHook postCheck
-  '';
-
-  postInstall = ''
-    installShellCompletion --cmd flyctl \
-      --bash <($out/bin/flyctl completion bash) \
-      --fish <($out/bin/flyctl completion fish) \
-      --zsh <($out/bin/flyctl completion zsh)
-    ln -s $out/bin/flyctl $out/bin/fly
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = flyctl;
-    command = "HOME=$(mktemp -d) flyctl version";
-    version = "v${flyctl.version}";
-  };
-
-  meta = {
-    description = "Command line tools for fly.io services";
-    downloadPage = "https://github.com/superfly/flyctl";
-    homepage = "https://fly.io/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ adtya jsierles techknowlogick RaghavSood teutat3s ];
-    mainProgram = "flyctl";
-  };
-}
diff --git a/pkgs/development/web/flyctl/disable-auto-update.patch b/pkgs/development/web/flyctl/disable-auto-update.patch
deleted file mode 100644
index 3fe6048871e4..000000000000
--- a/pkgs/development/web/flyctl/disable-auto-update.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From a46bc88829282032ab1d68ef6d67d25421ab8d32 Mon Sep 17 00:00:00 2001
-From: Gabriel Simmer <g@gmem.ca>
-Date: Fri, 21 Jul 2023 08:16:52 +0100
-Subject: [PATCH] Disable auto update
-
----
- internal/config/config.go | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/internal/config/config.go b/internal/config/config.go
-index 04583ca5..1b085b55 100644
---- a/internal/config/config.go
-+++ b/internal/config/config.go
-@@ -173,7 +173,7 @@ func (cfg *Config) applyFile(path string) (err error) {
- 		SyntheticsAgent bool   `yaml:"synthetics_agent"`
- 	}
- 	w.SendMetrics = true
--	w.AutoUpdate = true
-+	w.AutoUpdate = false
- 	w.SyntheticsAgent = true
- 
- 	if err = unmarshal(path, &w); err == nil {
--- 
-2.45.2
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a83767058ee7..7aab57b85c99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14504,8 +14504,6 @@ with pkgs;
 
   flasm = callPackage ../development/compilers/flasm { };
 
-  flyctl = callPackage ../development/web/flyctl { };
-
   fluidd = callPackage ../applications/misc/fluidd { };
 
   flutterPackages-bin = recurseIntoAttrs (callPackage ../development/compilers/flutter { });
