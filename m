From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helm: use version from k8s.io/client-go - fixes #277657
Date: Thu, 18 Jan 2024 18:30:07 +0000
Message-ID: <281839.patch.0d8135b655f3@nixpkgs.nixlore.dev>
In-Reply-To: <281839@nixpkgs.nixlore.dev>
References: <281839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281839/commits/0d8135b655f393dbffd8628ecbe4c30e1ebaa60d
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses the version from k8s.io/client-go as the hardcoded version
as is done upstream

ref https://github.com/helm/helm/blob/276121c8693b48978eae5c09602b1e74d9a2a7e6/Makefile#L62
---
 .../networking/cluster/helm/default.nix       | 34 ++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
index cb6ddb001520..7ee316041be8 100644
--- a/pkgs/applications/networking/cluster/helm/default.nix
+++ b/pkgs/applications/networking/cluster/helm/default.nix
@@ -1,4 +1,10 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, kubernetes-helm }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, testers
+, kubernetes-helm
+}:
 
 buildGoModule rec {
   pname = "kubernetes-helm";
@@ -20,6 +26,32 @@ buildGoModule rec {
     "-X helm.sh/helm/v3/internal/version.gitCommit=${src.rev}"
   ];
 
+  /* tests have v1.20.0 hardcoded.
+     since we *only* need it for tests and checkFlags comes last
+     this effectivly overrides it only for tests.
+   */
+
+  # this sets k8sVersionMajor/Minor based on the k8s.io/client-go version
+  # ref https://github.com/helm/helm/blob/276121c8693b48978eae5c09602b1e74d9a2a7e6/Makefile#L62
+  postConfigure = ''
+    K8S_MODULES_VER=$(go list -f '{{.Version}}' -m k8s.io/client-go)
+    K8S_MODULES_VER=''${K8S_MODULES_VER//"."/" "}
+    K8S_MODULES_VER=''${K8S_MODULES_VER//"v"/""}
+    K8S_MODULES_MAJOR_VER=$(( $(echo "$K8S_MODULES_VER" | cut -d" " -f1) + 1 ))
+    K8S_MODULES_MINOR_VER=$(echo "$K8S_MODULES_VER" | cut -d" " -f2)
+    ldflags="$ldflags -X helm.sh/helm/v3/pkg/lint/rules.k8sVersionMajor=''${K8S_MODULES_MAJOR_VER}"
+    ldflags="$ldflags -X helm.sh/helm/v3/pkg/lint/rules.k8sVersionMinor=''${K8S_MODULES_MINOR_VER}"
+    ldflags="$ldflags -X helm.sh/helm/v3/pkg/chartutil.k8sVersionMajor=''${K8S_MODULES_MAJOR_VER}"
+    ldflags="$ldflags -X helm.sh/helm/v3/pkg/chartutil.k8sVersionMinor=''${K8S_MODULES_MINOR_VER}"
+  '';
+
+  checkFlags = [
+    "-X helm.sh/helm/v3/pkg/lint/rules.k8sVersionMajor=20"
+    "-X helm.sh/helm/v3/pkg/lint/rules.k8sVersionMinor=0"
+    "-X helm.sh/helm/v3/pkg/chartutil.k8sVersionMajor=20"
+    "-X helm.sh/helm/v3/pkg/chartutil.k8sVersionMinor=0"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   preCheck = ''
