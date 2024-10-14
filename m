From: "Marcelo Giles" <marcelogiles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] k8sgpt: move to by-name
Date: Mon, 14 Oct 2024 08:10:42 +0000
Message-ID: <348479.patch.32493e4e7cff@nixpkgs.nixlore.dev>
In-Reply-To: <348479@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479/commits/32493e4e7cffbc6a68467d14ed016d5bcaba5c37
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/k8sgpt/default.nix     | 33 -------------------
 pkgs/by-name/k8/k8sgpt/package.nix            | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/k8sgpt/default.nix
 create mode 100644 pkgs/by-name/k8/k8sgpt/package.nix

diff --git a/pkgs/applications/networking/cluster/k8sgpt/default.nix b/pkgs/applications/networking/cluster/k8sgpt/default.nix
deleted file mode 100644
index 46fe219868ef..000000000000
--- a/pkgs/applications/networking/cluster/k8sgpt/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "k8sgpt";
-  version = "0.3.30";
-
-  src = fetchFromGitHub {
-    owner = "k8sgpt-ai";
-    repo = "k8sgpt";
-    rev = "v${version}";
-    hash = "sha256-iseyvGo9fitt8bAlbU3wF7bBLz66fijb8h35aank+0k=";
-  };
-
-  vendorHash = "sha256-YpCn7hZkMj3/dIC/ZMslTjXcumCH3LH/A7pjfJ0pUd4=";
-
-  CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s" "-w"
-    "-X main.version=v${version}"
-    "-X main.commit=${src.rev}"
-    "-X main.date=1970-01-01-00:00:01"
-  ];
-
-  meta = {
-    description = "Giving Kubernetes Superpowers to everyone";
-    mainProgram = "k8sgpt";
-    homepage = "https://k8sgpt.ai";
-    changelog = "https://github.com/k8sgpt-ai/k8sgpt/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ developer-guy kranurag7 ];
-  };
-}
diff --git a/pkgs/by-name/k8/k8sgpt/package.nix b/pkgs/by-name/k8/k8sgpt/package.nix
new file mode 100644
index 000000000000..46fe219868ef
--- /dev/null
+++ b/pkgs/by-name/k8/k8sgpt/package.nix
@@ -0,0 +1,33 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "k8sgpt";
+  version = "0.3.30";
+
+  src = fetchFromGitHub {
+    owner = "k8sgpt-ai";
+    repo = "k8sgpt";
+    rev = "v${version}";
+    hash = "sha256-iseyvGo9fitt8bAlbU3wF7bBLz66fijb8h35aank+0k=";
+  };
+
+  vendorHash = "sha256-YpCn7hZkMj3/dIC/ZMslTjXcumCH3LH/A7pjfJ0pUd4=";
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s" "-w"
+    "-X main.version=v${version}"
+    "-X main.commit=${src.rev}"
+    "-X main.date=1970-01-01-00:00:01"
+  ];
+
+  meta = {
+    description = "Giving Kubernetes Superpowers to everyone";
+    mainProgram = "k8sgpt";
+    homepage = "https://k8sgpt.ai";
+    changelog = "https://github.com/k8sgpt-ai/k8sgpt/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ developer-guy kranurag7 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 489fe0a38e1a..593c677aa8aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30562,8 +30562,6 @@ with pkgs;
 
   kubevpn = callPackage ../applications/networking/cluster/kubevpn { };
 
-  k8sgpt = callPackage ../applications/networking/cluster/k8sgpt { };
-
   k9s = callPackage ../applications/networking/cluster/k9s { };
 
   kubecm = callPackage ../applications/networking/cluster/kubecm { };
