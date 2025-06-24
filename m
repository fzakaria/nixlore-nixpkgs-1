From: "Rajwol Chapagain" <rajwolchapagain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.opentelemetry-resourcedetector-gcp: init at 1.9.0
Date: Tue, 24 Jun 2025 16:27:38 +0000
Message-ID: <419611.patch.d8dd689affac@nixpkgs.nixlore.dev>
In-Reply-To: <419611@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611/commits/d8dd689affac8971b293e2f3df1a031d4f897523
X-GitHub-Login: RajwolChapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a required dependency of opentelemetry-exporter-gcp-trace, which will be added in a later commit.
---
 .../default.nix                               | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
new file mode 100644
index 000000000000..a613982616c7
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+
+  # dependencies
+  opentelemetry-api,
+  opentelemetry-sdk,
+  requests,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "opentelemetry-resourcedetector-gcp";
+  version = "1.9.0";
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "GoogleCloudPlatform";
+    repo = "opentelemetry-operations-python";
+    tag = "v${version}";
+    hash = "sha256-aBDY6Ux8yeiD2/NqOHnbZSmRrCORlEqHQcPLC7OEfvU=";
+  };
+
+  sourceRoot = "${src.name}/opentelemetry-resourcedetector-gcp";
+
+  dependencies = [
+    opentelemetry-api
+    opentelemetry-sdk
+    requests
+    typing-extensions
+  ];
+
+  meta = with lib; {
+    description = "OpenTelemetry Python library for detecting GCP resources like GCE, GKE, etc.";
+    homepage = "https://github.com/GoogleCloudPlatform/opentelemetry-operations-python/tree/main/opentelemetry-resourcedetector-gcp";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ RajwolChapagain ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c5a2e934e94b..035171afef83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10750,6 +10750,10 @@ self: super: with self; {
 
   opentelemetry-proto = callPackage ../development/python-modules/opentelemetry-proto { };
 
+  opentelemetry-resourcedetector-gcp =
+    callPackage ../development/python-modules/opentelemetry-resourcedetector-gcp
+      { };
+
   opentelemetry-sdk = callPackage ../development/python-modules/opentelemetry-sdk { };
 
   opentelemetry-semantic-conventions =
