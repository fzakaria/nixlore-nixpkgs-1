From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-rasdaemon-exporter: init at unstable-2023-03-15
Date: Thu, 19 Dec 2024 14:26:28 +0000
Message-ID: <366557.patch.954251549e1c@nixpkgs.nixlore.dev>
In-Reply-To: <366557@nixpkgs.nixlore.dev>
References: <366557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366557/commits/954251549e1cd30c549d7e8df564a611023a5391
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rasdaemon exporter for Prometheus

(cherry picked from commit 1351f1f58740ac77c350a6d704b35272ce29da65)
---
 .../prometheus-rasdaemon-exporter/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix b/pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix
new file mode 100644
index 000000000000..97349f5a1086
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-rasdaemon-exporter/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "prometheus-rasdaemon-exporter";
+  version = "unstable-2023-03-15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sanecz";
+    repo = "prometheus-rasdaemon-exporter";
+    rev = "e37084edeb4d397dd360298cb22f18f83a35ff46";
+    hash = "sha256-O0Zzog+5jDixFRGbqmjPYi6JDpHbxpU4hKfsqTnexS8=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.1.dev9+ge37084e";
+
+  dependencies = with python3Packages; [
+    prometheus-client
+  ];
+
+  pythonImportsCheck = [
+    "prometheus_rasdaemon_exporter"
+  ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Rasdaemon exporter for Prometheus";
+    homepage = "https://github.com/sanecz/prometheus-rasdaemon-exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+    mainProgram = "prometheus-rasdaemon-exporter";
+  };
+}
