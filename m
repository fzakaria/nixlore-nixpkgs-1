From: "Rajwol Chapagain" <rajwolchapagain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Reduce scope of with in meta attribute set
Date: Tue, 24 Jun 2025 16:27:46 +0000
Message-ID: <419611.patch.042b54c1d891@nixpkgs.nixlore.dev>
In-Reply-To: <419611@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611/commits/042b54c1d891d25c17a0ce03c23fbbad0e97758b
X-GitHub-Login: RajwolChapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-adk/default.nix      | 6 +++---
 .../python-modules/google-cloud-aiplatform/default.nix      | 6 +++---
 .../opentelemetry-exporter-gcp-trace/default.nix            | 6 +++---
 .../opentelemetry-resourcedetector-gcp/default.nix          | 6 +++---
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/google-adk/default.nix b/pkgs/development/python-modules/google-adk/default.nix
index 3b6f7b2c22fe..dd5412c63811 100644
--- a/pkgs/development/python-modules/google-adk/default.nix
+++ b/pkgs/development/python-modules/google-adk/default.nix
@@ -106,10 +106,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "google.adk" ];
 
-  meta = with lib; {
+  meta = {
     description = "An open-source, Python toolkit for building, evaluating, and deploying sophisticated AI agents.";
     homepage = "https://github.com/google/adk-python";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ RajwolChapagain ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ RajwolChapagain ];
   };
 }
diff --git a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
index e9931bc0b1ce..61245d3625d7 100644
--- a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
+++ b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
@@ -45,10 +45,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "google.cloud.aiplatform" ];
 
-  meta = with lib; {
+  meta = {
     description = "A Python SDK for Vertex AI, a fully managed, end-to-end platform for data science and machine learning.";
     homepage = "https://github.com/googleapis/python-aiplatform";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ RajwolChapagain ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ RajwolChapagain ];
   };
 }
diff --git a/pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix
index e0b4f4f3f213..8432c0b154b9 100644
--- a/pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix
@@ -36,10 +36,10 @@ buildPythonPackage rec {
     "opentelemetry.exporter.cloud_trace"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "OpenTelemetry Python exporter for Google Cloud Trace";
     homepage = "https://github.com/GoogleCloudPlatform/opentelemetry-operations-python/tree/main/opentelemetry-exporter-gcp-trace";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ RajwolChapagain ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ RajwolChapagain ];
   };
 }
diff --git a/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
index a62bc6e33aa0..2a1071cd341b 100644
--- a/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
@@ -31,10 +31,10 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  meta = with lib; {
+  meta = {
     description = "OpenTelemetry Python library for detecting GCP resources like GCE, GKE, etc.";
     homepage = "https://github.com/GoogleCloudPlatform/opentelemetry-operations-python/tree/main/opentelemetry-resourcedetector-gcp";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ RajwolChapagain ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ RajwolChapagain ];
   };
 }
