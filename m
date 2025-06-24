From: "Rajwol Chapagain" <rajwolchapagain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Remove pythonOlder 3.9
Date: Tue, 24 Jun 2025 16:27:45 +0000
Message-ID: <419611.patch.40e09699c8e7@nixpkgs.nixlore.dev>
In-Reply-To: <419611@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611/commits/40e09699c8e7ab86d508d85a4722a5217446d114
X-GitHub-Login: RajwolChapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because python versions older than 3.9 aren't supported in nixpkgs anymore
---
 pkgs/development/python-modules/google-adk/default.nix     | 7 +++----
 .../python-modules/google-cloud-aiplatform/default.nix     | 2 --
 .../opentelemetry-exporter-gcp-trace/default.nix           | 2 --
 .../opentelemetry-resourcedetector-gcp/default.nix         | 2 --
 4 files changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/google-adk/default.nix b/pkgs/development/python-modules/google-adk/default.nix
index 0d2fcea5ac1d..3b6f7b2c22fe 100644
--- a/pkgs/development/python-modules/google-adk/default.nix
+++ b/pkgs/development/python-modules/google-adk/default.nix
@@ -48,7 +48,6 @@ buildPythonPackage rec {
   version = "1.4.2";
   pyproject = true;
 
-
   build-system = [
     flit-core
     setuptools
@@ -107,10 +106,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "google.adk" ];
 
-  meta = {
+  meta = with lib; {
     description = "An open-source, Python toolkit for building, evaluating, and deploying sophisticated AI agents.";
     homepage = "https://github.com/google/adk-python";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ RajwolChapagain ];
+    license = licenses.asl20;
+    maintainers = with maintainers; [ RajwolChapagain ];
   };
 }
diff --git a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
index dfbcf17e788f..e9931bc0b1ce 100644
--- a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
+++ b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   pname = "google-cloud-aiplatform";
   version = "1.98.0";
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-aiplatform";
diff --git a/pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix
index c0bdb8e3b945..e0b4f4f3f213 100644
--- a/pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-exporter-gcp-trace/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   pname = "opentelemetry-exporter-gcp-trace";
   version = "1.9.0";
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "opentelemetry-operations-python";
diff --git a/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
index a613982616c7..a62bc6e33aa0 100644
--- a/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   pname = "opentelemetry-resourcedetector-gcp";
   version = "1.9.0";
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "opentelemetry-operations-python";
