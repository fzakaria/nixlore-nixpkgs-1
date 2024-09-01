From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] velero: migrate to by-name
Date: Sun, 01 Sep 2024 09:37:25 +0000
Message-ID: <338766.patch.3397a57a53da@nixpkgs.nixlore.dev>
In-Reply-To: <338766@nixpkgs.nixlore.dev>
References: <338766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338766/commits/3397a57a53da264badea147ee69ad854c126b6a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/velero/default.nix     | 49 -------------------
 pkgs/by-name/ve/velero/package.nix            | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/velero/default.nix
 create mode 100644 pkgs/by-name/ve/velero/package.nix

diff --git a/pkgs/applications/networking/cluster/velero/default.nix b/pkgs/applications/networking/cluster/velero/default.nix
deleted file mode 100644
index a27d844a4e2e..000000000000
--- a/pkgs/applications/networking/cluster/velero/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
-
-buildGoModule rec {
-  pname = "velero";
-  version = "1.14.1";
-
-
-  src = fetchFromGitHub {
-    owner = "vmware-tanzu";
-    repo = "velero";
-    rev = "v${version}";
-    sha256 = "sha256-rXWBTPM3dCGON1DvpCOsA4C4mAuVDqV9YbrvP5yDCa0=";
-  };
-
-  ldflags = [
-    "-s" "-w"
-    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.Version=v${version}"
-    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.ImageRegistry=velero"
-    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.GitTreeState=clean"
-    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.GitSHA=none"
-  ];
-
-  vendorHash = "sha256-HpPJXYBrk5qfV01VOqXGpn4waEONJa61mqLbEsuwrEs=";
-
-  excludedPackages = [ "issue-template-gen" "release-tools" "v1" "velero-restic-restore-helper" ];
-
-  doCheck = false; # Tests expect a running cluster see https://github.com/vmware-tanzu/velero/tree/main/test/e2e
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/velero version --client-only | grep ${version} > /dev/null
-  '';
-
-  nativeBuildInputs = [ installShellFiles ];
-  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
-    $out/bin/velero completion bash > velero.bash
-    $out/bin/velero completion zsh > velero.zsh
-    installShellCompletion velero.{bash,zsh}
-  '';
-
-  meta = with lib; {
-    description =
-      "A utility for managing disaster recovery, specifically for your Kubernetes cluster resources and persistent volumes";
-    homepage = "https://velero.io/";
-    changelog =
-      "https://github.com/vmware-tanzu/velero/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = [ maintainers.mbode maintainers.bryanasdev000 ];
-  };
-}
diff --git a/pkgs/by-name/ve/velero/package.nix b/pkgs/by-name/ve/velero/package.nix
new file mode 100644
index 000000000000..a27d844a4e2e
--- /dev/null
+++ b/pkgs/by-name/ve/velero/package.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "velero";
+  version = "1.14.1";
+
+
+  src = fetchFromGitHub {
+    owner = "vmware-tanzu";
+    repo = "velero";
+    rev = "v${version}";
+    sha256 = "sha256-rXWBTPM3dCGON1DvpCOsA4C4mAuVDqV9YbrvP5yDCa0=";
+  };
+
+  ldflags = [
+    "-s" "-w"
+    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.Version=v${version}"
+    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.ImageRegistry=velero"
+    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.GitTreeState=clean"
+    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.GitSHA=none"
+  ];
+
+  vendorHash = "sha256-HpPJXYBrk5qfV01VOqXGpn4waEONJa61mqLbEsuwrEs=";
+
+  excludedPackages = [ "issue-template-gen" "release-tools" "v1" "velero-restic-restore-helper" ];
+
+  doCheck = false; # Tests expect a running cluster see https://github.com/vmware-tanzu/velero/tree/main/test/e2e
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/velero version --client-only | grep ${version} > /dev/null
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+    $out/bin/velero completion bash > velero.bash
+    $out/bin/velero completion zsh > velero.zsh
+    installShellCompletion velero.{bash,zsh}
+  '';
+
+  meta = with lib; {
+    description =
+      "A utility for managing disaster recovery, specifically for your Kubernetes cluster resources and persistent volumes";
+    homepage = "https://velero.io/";
+    changelog =
+      "https://github.com/vmware-tanzu/velero/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = [ maintainers.mbode maintainers.bryanasdev000 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1352af0af5c4..1eb12babe3ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38163,8 +38163,6 @@ with pkgs;
 
   helmsman = callPackage ../applications/networking/cluster/helmsman { };
 
-  velero = callPackage ../applications/networking/cluster/velero { };
-
   hplip = callPackage ../misc/drivers/hplip { };
 
   hplipWithPlugin = hplip.override { withPlugin = true; };
