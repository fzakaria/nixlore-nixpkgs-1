From: "Rajwol Chapagain" <rajwolchapagain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.opentelemetry-exporter-gcp-trace: init at 1.9.0
Date: Tue, 24 Jun 2025 16:27:39 +0000
Message-ID: <419611.patch.74281f82abcf@nixpkgs.nixlore.dev>
In-Reply-To: <419611@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611/commits/74281f82abcf56074453df1daadc160542e2025e
X-GitHub-Login: RajwolChapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a required dependency of google-adk, which will be added in a later commit.
---
 .../default.nix                               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix
new file mode 100644
index 000000000000..c0bdb8e3b945
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+
+  # dependencies
+  google-cloud-trace,
+  opentelemetry-api,
+  opentelemetry-resourcedetector-gcp,
+  opentelemetry-sdk,
+}:
+
+buildPythonPackage rec {
+  pname = "opentelemetry-exporter-gcp-trace";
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
+  sourceRoot = "${src.name}/opentelemetry-exporter-gcp-trace";
+
+  dependencies = [
+    google-cloud-trace
+    opentelemetry-api
+    opentelemetry-resourcedetector-gcp
+    opentelemetry-sdk
+  ];
+
+  pythonImportsCheck = [
+    "opentelemetry.trace"
+    "opentelemetry.exporter.cloud_trace"
+  ];
+
+  meta = with lib; {
+    description = "OpenTelemetry Python exporter for Google Cloud Trace";
+    homepage = "https://github.com/GoogleCloudPlatform/opentelemetry-operations-python/tree/main/opentelemetry-exporter-gcp-trace";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ RajwolChapagain ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 035171afef83..86e143441417 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10656,6 +10656,10 @@ self: super: with self; {
 
   opentelemetry-api = callPackage ../development/python-modules/opentelemetry-api { };
 
+  opentelemetry-exporter-gcp-trace =
+    callPackage ../development/python-modules/opentelemetry-exporter-gcp-trace
+      { };
+
   opentelemetry-exporter-otlp =
     callPackage ../development/python-modules/opentelemetry-exporter-otlp
       { };
