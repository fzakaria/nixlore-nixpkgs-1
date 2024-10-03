From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubelogin-oidc: 1.30.0 -> 1.30.1
Date: Thu, 03 Oct 2024 07:10:54 +0000
Message-ID: <346100.patch.480e612f88d2@nixpkgs.nixlore.dev>
In-Reply-To: <346100@nixpkgs.nixlore.dev>
References: <346100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346100/commits/480e612f88d2f2e4cb6fe38b77578c28d2e4deb6
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Diff: https://github.com/int128/kubelogin/compare/v1.30.0...v1.30.1
- Pinned buildGo123Module to fix build
- Added version in ldflags for correct version reporting
- Run all package tests during build
- Moved to by-name
- Added myself as maintainer
---
 .../cluster/kubelogin-oidc/default.nix        | 31 ------------
 pkgs/by-name/ku/kubelogin-oidc/package.nix    | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kubelogin-oidc/default.nix
 create mode 100644 pkgs/by-name/ku/kubelogin-oidc/package.nix

diff --git a/pkgs/applications/networking/cluster/kubelogin-oidc/default.nix b/pkgs/applications/networking/cluster/kubelogin-oidc/default.nix
deleted file mode 100644
index e7d879a83aac..000000000000
--- a/pkgs/applications/networking/cluster/kubelogin-oidc/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "kubelogin";
-  version = "1.30.0";
-
-  src = fetchFromGitHub {
-    owner = "int128";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-DHg46t0gMypK6Nj428gpOMtPuA+XcW4IJU39CHTVGPw=";
-  };
-
-  subPackages = ["."];
-
-  vendorHash = "sha256-gr+SsC7MiLj/MZ8kca5Hcfge+7Pm4y963TfwyKHEhBY=";
-
-  # Rename the binary instead of symlinking to avoid conflict with the
-  # Azure version of kubelogin
-  postInstall = ''
-    mv $out/bin/kubelogin $out/bin/kubectl-oidc_login
-  '';
-
-  meta = with lib; {
-    description = "Kubernetes credential plugin implementing OpenID Connect (OIDC) authentication";
-    mainProgram = "kubectl-oidc_login";
-    inherit (src.meta) homepage;
-    license = licenses.asl20;
-    maintainers = with maintainers; [ benley ];
-  };
-}
diff --git a/pkgs/by-name/ku/kubelogin-oidc/package.nix b/pkgs/by-name/ku/kubelogin-oidc/package.nix
new file mode 100644
index 000000000000..efc658aae6a8
--- /dev/null
+++ b/pkgs/by-name/ku/kubelogin-oidc/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGo123Module,
+  fetchFromGitHub,
+}:
+
+buildGo123Module rec {
+  pname = "kubelogin";
+  version = "1.30.1";
+
+  src = fetchFromGitHub {
+    owner = "int128";
+    repo = "kubelogin";
+    rev = "v${version}";
+    hash = "sha256-aoLPT3lX+q426QlxAPsjeQyTZMnmqMGh85jJPU7lQVU=";
+  };
+
+  subPackages = [ "." ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+  ];
+
+  vendorHash = "sha256-gr+SsC7MiLj/MZ8kca5Hcfge+7Pm4y963TfwyKHEhBY=";
+
+  # test all packages
+  preCheck = ''
+    unset subPackages
+  '';
+
+  # Rename the binary instead of symlinking to avoid conflict with the
+  # Azure version of kubelogin
+  postInstall = ''
+    mv $out/bin/kubelogin $out/bin/kubectl-oidc_login
+  '';
+
+  meta = {
+    description = "Kubernetes credential plugin implementing OpenID Connect (OIDC) authentication";
+    mainProgram = "kubectl-oidc_login";
+    inherit (src.meta) homepage;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      benley
+      nevivurn
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 119a484eaadb..3b0f6f45cb2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30755,8 +30755,6 @@ with pkgs;
 
   kubelogin = callPackage ../applications/networking/cluster/kubelogin { };
 
-  kubelogin-oidc = callPackage ../applications/networking/cluster/kubelogin-oidc { };
-
   kubevpn = callPackage ../applications/networking/cluster/kubevpn { };
 
   k8sgpt = callPackage ../applications/networking/cluster/k8sgpt { };
