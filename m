From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kubent: migrate to pkgs/by-name
Date: Mon, 14 Oct 2024 15:19:20 +0000
Message-ID: <348553.patch.32695b36869b@nixpkgs.nixlore.dev>
In-Reply-To: <348553@nixpkgs.nixlore.dev>
References: <348553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348553/commits/32695b36869b14ac2cf04f8fb4f48f9709e84fc1
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubent/default.nix     | 43 -------------------
 pkgs/by-name/ku/kubent/package.nix            | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 43 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/kubent/default.nix
 create mode 100644 pkgs/by-name/ku/kubent/package.nix

diff --git a/pkgs/applications/networking/cluster/kubent/default.nix b/pkgs/applications/networking/cluster/kubent/default.nix
deleted file mode 100644
index df26d5e2cb50..000000000000
--- a/pkgs/applications/networking/cluster/kubent/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  kubent,
-  lib,
-  testers,
-}:
-
-buildGoModule rec {
-  pname = "kubent";
-  version = "0.7.3";
-
-  src = fetchFromGitHub {
-    owner = "doitintl";
-    repo = "kube-no-trouble";
-    rev = version;
-    hash = "sha256-7bn7DxbZ/Nqob7ZEWRy1UVg97FiJN5JWEgpH1CDz6jQ=";
-  };
-
-  vendorHash = "sha256-+V+/TK60V8NYUDfF5/EgSZg4CLBn6Mt57diiyXm179k=";
-
-  ldflags = [
-    "-w"
-    "-s"
-    "-X main.version=v${version}"
-  ];
-
-  subPackages = [ "cmd/kubent" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = kubent;
-    command = "kubent --version";
-    version = "v${version}";
-  };
-
-  meta = {
-    description = "Easily check your cluster for use of deprecated APIs";
-    homepage = "https://github.com/doitintl/kube-no-trouble";
-    license = lib.licenses.mit;
-    mainProgram = "kubent";
-    maintainers = with lib.maintainers; [ peterromfeldhk ];
-  };
-}
diff --git a/pkgs/by-name/ku/kubent/package.nix b/pkgs/by-name/ku/kubent/package.nix
new file mode 100644
index 000000000000..df26d5e2cb50
--- /dev/null
+++ b/pkgs/by-name/ku/kubent/package.nix
@@ -0,0 +1,43 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  kubent,
+  lib,
+  testers,
+}:
+
+buildGoModule rec {
+  pname = "kubent";
+  version = "0.7.3";
+
+  src = fetchFromGitHub {
+    owner = "doitintl";
+    repo = "kube-no-trouble";
+    rev = version;
+    hash = "sha256-7bn7DxbZ/Nqob7ZEWRy1UVg97FiJN5JWEgpH1CDz6jQ=";
+  };
+
+  vendorHash = "sha256-+V+/TK60V8NYUDfF5/EgSZg4CLBn6Mt57diiyXm179k=";
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X main.version=v${version}"
+  ];
+
+  subPackages = [ "cmd/kubent" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = kubent;
+    command = "kubent --version";
+    version = "v${version}";
+  };
+
+  meta = {
+    description = "Easily check your cluster for use of deprecated APIs";
+    homepage = "https://github.com/doitintl/kube-no-trouble";
+    license = lib.licenses.mit;
+    mainProgram = "kubent";
+    maintainers = with lib.maintainers; [ peterromfeldhk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 491f6c861dea..2084c1322cb4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30468,8 +30468,6 @@ with pkgs;
 
   kubemqctl = callPackage ../applications/networking/cluster/kubemqctl { };
 
-  kubent = callPackage ../applications/networking/cluster/kubent { };
-
   kubeseal = callPackage ../applications/networking/cluster/kubeseal { };
 
   kubestroyer = callPackage ../tools/security/kubestroyer { };
