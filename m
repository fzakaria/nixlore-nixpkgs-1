From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] treewide: replace excludedPackages with subPackages in Go packages
Date: Sun, 28 Jan 2024 16:39:10 +0000
Message-ID: <284568.patch.5cff19e2b1eb@nixpkgs.nixlore.dev>
In-Reply-To: <284568@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568/commits/5cff19e2b1ebbe0ef83067b29a36c9611a5dd870
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most packages should specify subPackages instead of excludedPackages,
as it makes the build more precise and is clearer in general.
---
 pkgs/applications/networking/cluster/ktop/default.nix    | 5 +----
 pkgs/applications/networking/cluster/velero/default.nix  | 9 +++++++--
 pkgs/applications/version-management/git-bug/default.nix | 2 +-
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/ktop/default.nix b/pkgs/applications/networking/cluster/ktop/default.nix
index 58fca5221c0d..5cc407b74fc2 100644
--- a/pkgs/applications/networking/cluster/ktop/default.nix
+++ b/pkgs/applications/networking/cluster/ktop/default.nix
@@ -3,7 +3,6 @@
 buildGoModule rec {
   pname = "ktop";
   version = "0.3.5";
-  excludedPackages = [".ci"];
 
   src = fetchFromGitHub {
     owner = "vladimirvivien";
@@ -15,9 +14,7 @@ buildGoModule rec {
   vendorHash = "sha256-IiAMmHOq69WMT2B1q9ZV2fGDnLr7AbRm1P7ACSde2FE=";
   ldflags = [ "-s" "-w" "-X github.com/vladimirvivien/ktop/buildinfo.Version=v${version}" ];
 
-  postInstall = ''
-    rm $out/bin/hack
-  '';
+  subPackages = [ "." ];
 
   doCheck = false;
 
diff --git a/pkgs/applications/networking/cluster/velero/default.nix b/pkgs/applications/networking/cluster/velero/default.nix
index 7700ab1e6ab6..4e6f64eb0ad1 100644
--- a/pkgs/applications/networking/cluster/velero/default.nix
+++ b/pkgs/applications/networking/cluster/velero/default.nix
@@ -13,7 +13,8 @@ buildGoModule rec {
   };
 
   ldflags = [
-    "-s" "-w"
+    "-s"
+    "-w"
     "-X github.com/vmware-tanzu/velero/pkg/buildinfo.Version=v${version}"
     "-X github.com/vmware-tanzu/velero/pkg/buildinfo.ImageRegistry=velero"
     "-X github.com/vmware-tanzu/velero/pkg/buildinfo.GitTreeState=clean"
@@ -22,7 +23,11 @@ buildGoModule rec {
 
   vendorHash = "sha256-Fu4T2VEW5s/KCdgJLk3bf0wIUhKULK6QuNEmL99MUCI=";
 
-  excludedPackages = [ "issue-template-gen" "release-tools" "v1" "velero-restic-restore-helper" ];
+  subPackages = [
+    "cmd/velero"
+    "cmd/velero-helper"
+    "cmd/velero-restore-helper"
+  ];
 
   doCheck = false; # Tests expect a running cluster see https://github.com/vmware-tanzu/velero/tree/main/test/e2e
   doInstallCheck = true;
diff --git a/pkgs/applications/version-management/git-bug/default.nix b/pkgs/applications/version-management/git-bug/default.nix
index 588ef81ced00..6f4bc8fdab71 100644
--- a/pkgs/applications/version-management/git-bug/default.nix
+++ b/pkgs/applications/version-management/git-bug/default.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
 
   doCheck = false;
 
-  excludedPackages = [ "doc" "misc" ];
+  subPackages = [ "." ];
 
   ldflags = [
     "-X github.com/MichaelMure/git-bug/commands.GitCommit=v${version}"
