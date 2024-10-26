From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-pushgateway: Migrated to by-name.
Date: Sat, 26 Oct 2024 13:13:01 +0000
Message-ID: <351438.patch.28bae7c07d2b@nixpkgs.nixlore.dev>
In-Reply-To: <351438@nixpkgs.nixlore.dev>
References: <351438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351438/commits/28bae7c07d2b867a67c0558ef13b95b2506ce7b0
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-pushgateway/package.nix     | 40 +++++++++++++++++++
 .../monitoring/prometheus/pushgateway.nix     | 40 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 40 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-pushgateway/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/pushgateway.nix

diff --git a/pkgs/by-name/pr/prometheus-pushgateway/package.nix b/pkgs/by-name/pr/prometheus-pushgateway/package.nix
new file mode 100644
index 000000000000..fde0bab36916
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-pushgateway/package.nix
@@ -0,0 +1,40 @@
+{ lib, buildGoModule, fetchFromGitHub, nixosTests, testers, prometheus-pushgateway }:
+
+buildGoModule rec {
+  pname = "pushgateway";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "pushgateway";
+    rev = "v${version}";
+    sha256 = "sha256-Avp5hWRdkM/vCz6B/b7uOrnYjFrN5UkE7siK0+ANO1Q=";
+  };
+
+  vendorHash = "sha256-cyZ/LzKB3UlyqzID9f6I4niwJ/sPIm2htVOn3Ik2HAY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Version=${version}"
+    "-X github.com/prometheus/common/version.Revision=${version}"
+    "-X github.com/prometheus/common/version.Branch=${version}"
+    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+    "-X github.com/prometheus/common/version.BuildDate=19700101-00:00:00"
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests.prometheus) pushgateway;
+    version = testers.testVersion {
+      package = prometheus-pushgateway;
+    };
+  };
+
+  meta = with lib; {
+    description = "Allows ephemeral and batch jobs to expose metrics to Prometheus";
+    mainProgram = "pushgateway";
+    homepage = "https://github.com/prometheus/pushgateway";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ benley ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/pushgateway.nix b/pkgs/servers/monitoring/prometheus/pushgateway.nix
deleted file mode 100644
index fde0bab36916..000000000000
--- a/pkgs/servers/monitoring/prometheus/pushgateway.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests, testers, prometheus-pushgateway }:
-
-buildGoModule rec {
-  pname = "pushgateway";
-  version = "1.10.0";
-
-  src = fetchFromGitHub {
-    owner = "prometheus";
-    repo = "pushgateway";
-    rev = "v${version}";
-    sha256 = "sha256-Avp5hWRdkM/vCz6B/b7uOrnYjFrN5UkE7siK0+ANO1Q=";
-  };
-
-  vendorHash = "sha256-cyZ/LzKB3UlyqzID9f6I4niwJ/sPIm2htVOn3Ik2HAY=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/prometheus/common/version.Version=${version}"
-    "-X github.com/prometheus/common/version.Revision=${version}"
-    "-X github.com/prometheus/common/version.Branch=${version}"
-    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
-    "-X github.com/prometheus/common/version.BuildDate=19700101-00:00:00"
-  ];
-
-  passthru.tests = {
-    inherit (nixosTests.prometheus) pushgateway;
-    version = testers.testVersion {
-      package = prometheus-pushgateway;
-    };
-  };
-
-  meta = with lib; {
-    description = "Allows ephemeral and batch jobs to expose metrics to Prometheus";
-    mainProgram = "pushgateway";
-    homepage = "https://github.com/prometheus/pushgateway";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ benley ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc47d2ca4b0f..775e5706a8d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24947,7 +24947,6 @@ with pkgs;
   prometheus-postfix-exporter = callPackage ../servers/monitoring/prometheus/postfix-exporter.nix { };
   prometheus-postgres-exporter = callPackage ../servers/monitoring/prometheus/postgres-exporter.nix { };
   prometheus-process-exporter = callPackage ../servers/monitoring/prometheus/process-exporter.nix { };
-  prometheus-pushgateway = callPackage ../servers/monitoring/prometheus/pushgateway.nix { };
   prometheus-pve-exporter = callPackage ../servers/monitoring/prometheus/pve-exporter.nix { };
   prometheus-redis-exporter = callPackage ../servers/monitoring/prometheus/redis-exporter.nix { };
   prometheus-rabbitmq-exporter = callPackage ../servers/monitoring/prometheus/rabbitmq-exporter.nix { };
