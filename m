From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prow: move to by-name
Date: Thu, 29 Aug 2024 09:29:56 +0000
Message-ID: <338144.patch.13419f087628@nixpkgs.nixlore.dev>
In-Reply-To: <338144@nixpkgs.nixlore.dev>
References: <338144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338144/commits/13419f08762836e22952968c82a10ff59176b72c
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 .../networking/cluster/prow/default.nix       | 81 -------------------
 pkgs/by-name/pr/prow/package.nix              | 81 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 81 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/prow/default.nix
 create mode 100644 pkgs/by-name/pr/prow/package.nix

diff --git a/pkgs/applications/networking/cluster/prow/default.nix b/pkgs/applications/networking/cluster/prow/default.nix
deleted file mode 100644
index 55e138ccfcd6..000000000000
--- a/pkgs/applications/networking/cluster/prow/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  git,
-}:
-
-buildGoModule rec {
-  pname = "prow";
-  version = "0-unstable-2024-08-27";
-  rev = "195f38540f39dd3ec95ca2d7086487ec19922e61";
-
-  src = fetchFromGitHub {
-    inherit rev;
-
-    owner = "kubernetes-sigs";
-    repo = "prow";
-    hash = "sha256-/OhlJdxPa4rTuT7XIklx8vxprbENfasJYwiJxD4CeXY=";
-  };
-
-  vendorHash = "sha256-bJ0P/rHp+0zB/Dtp3F3n4AN3xF/A5qoq3lCQVBK+L4w=";
-
-  # doCheck = false;
-
-  subPackages = [
-    "cmd/admission"
-    "cmd/branchprotector"
-    "cmd/checkconfig"
-    "cmd/clonerefs"
-    "cmd/cm2kc"
-    "cmd/config-bootstrapper"
-    "cmd/crier"
-    "cmd/deck"
-    "cmd/entrypoint"
-    "cmd/exporter"
-    "cmd/external-plugins"
-    "cmd/gangway"
-    "cmd/gcsupload"
-    "cmd/generic-autobumper"
-    "cmd/gerrit"
-    "cmd/ghproxy"
-    "cmd/hmac"
-    "cmd/hook"
-    "cmd/horologium"
-    "cmd/initupload"
-    "cmd/invitations-accepter"
-    "cmd/jenkins-operator"
-    "cmd/mkpj"
-    "cmd/mkpod"
-    "cmd/moonraker"
-    "cmd/peribolos"
-    "cmd/phony"
-    "cmd/pipeline"
-    "cmd/prow-controller-manager"
-    "cmd/sidecar"
-    "cmd/sinker"
-    "cmd/status-reconciler"
-    "cmd/sub"
-    "cmd/tackle"
-    "cmd/tide"
-    "cmd/tot"
-    "cmd/webhook-server"
-  ];
-
-  nativeCheckInputs = [ git ];
-
-  meta = {
-    description = "Kubernetes based CI/CD system developed to serve the Kubernetes community";
-    longDescription = ''
-      Prow is a Kubernetes based CI/CD system. Jobs can be triggered by various
-      types of events and report their status to many different services. In
-      addition to job execution, Prow provides GitHub automation in the form of
-      policy enforcement, chat-ops via /foo style commands, and automatic PR
-      merging.
-    '';
-    homepage = "https://github.com/kubernetes-sigs/prow";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ kalbasit ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/by-name/pr/prow/package.nix b/pkgs/by-name/pr/prow/package.nix
new file mode 100644
index 000000000000..55e138ccfcd6
--- /dev/null
+++ b/pkgs/by-name/pr/prow/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+}:
+
+buildGoModule rec {
+  pname = "prow";
+  version = "0-unstable-2024-08-27";
+  rev = "195f38540f39dd3ec95ca2d7086487ec19922e61";
+
+  src = fetchFromGitHub {
+    inherit rev;
+
+    owner = "kubernetes-sigs";
+    repo = "prow";
+    hash = "sha256-/OhlJdxPa4rTuT7XIklx8vxprbENfasJYwiJxD4CeXY=";
+  };
+
+  vendorHash = "sha256-bJ0P/rHp+0zB/Dtp3F3n4AN3xF/A5qoq3lCQVBK+L4w=";
+
+  # doCheck = false;
+
+  subPackages = [
+    "cmd/admission"
+    "cmd/branchprotector"
+    "cmd/checkconfig"
+    "cmd/clonerefs"
+    "cmd/cm2kc"
+    "cmd/config-bootstrapper"
+    "cmd/crier"
+    "cmd/deck"
+    "cmd/entrypoint"
+    "cmd/exporter"
+    "cmd/external-plugins"
+    "cmd/gangway"
+    "cmd/gcsupload"
+    "cmd/generic-autobumper"
+    "cmd/gerrit"
+    "cmd/ghproxy"
+    "cmd/hmac"
+    "cmd/hook"
+    "cmd/horologium"
+    "cmd/initupload"
+    "cmd/invitations-accepter"
+    "cmd/jenkins-operator"
+    "cmd/mkpj"
+    "cmd/mkpod"
+    "cmd/moonraker"
+    "cmd/peribolos"
+    "cmd/phony"
+    "cmd/pipeline"
+    "cmd/prow-controller-manager"
+    "cmd/sidecar"
+    "cmd/sinker"
+    "cmd/status-reconciler"
+    "cmd/sub"
+    "cmd/tackle"
+    "cmd/tide"
+    "cmd/tot"
+    "cmd/webhook-server"
+  ];
+
+  nativeCheckInputs = [ git ];
+
+  meta = {
+    description = "Kubernetes based CI/CD system developed to serve the Kubernetes community";
+    longDescription = ''
+      Prow is a Kubernetes based CI/CD system. Jobs can be triggered by various
+      types of events and report their status to many different services. In
+      addition to job execution, Prow provides GitHub automation in the form of
+      policy enforcement, chat-ops via /foo style commands, and automatic PR
+      merging.
+    '';
+    homepage = "https://github.com/kubernetes-sigs/prow";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kalbasit ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f232039d14d8..e7fcca612764 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38917,8 +38917,6 @@ with pkgs;
 
   jx = callPackage ../applications/networking/cluster/jx { };
 
-  prow = callPackage ../applications/networking/cluster/prow { };
-
   pv-migrate = callPackage ../applications/networking/cluster/pv-migrate { };
 
   tagref = callPackage ../tools/misc/tagref { };
