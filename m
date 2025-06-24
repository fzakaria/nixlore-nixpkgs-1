From: "Rajwol Chapagain" <rajwolchapagain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.google-cloud-aiplatform: init at 1.98.0
Date: Tue, 24 Jun 2025 16:27:41 +0000
Message-ID: <419611.patch.e45864618606@nixpkgs.nixlore.dev>
In-Reply-To: <419611@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611/commits/e458646186061d8c2b85421d1725f71ba6063d58
X-GitHub-Login: RajwolChapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a required dependency of google-adk, which will be added in a later commit.
---
 .../google-cloud-aiplatform/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-cloud-aiplatform/default.nix

diff --git a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
new file mode 100644
index 000000000000..dfbcf17e788f
--- /dev/null
+++ b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+
+  # dependencies
+  google-api-core,
+  google-auth,
+  google-cloud-core,
+  google-cloud-storage_2_19,
+  google-cloud-bigquery,
+  google-cloud-resource-manager,
+  grpcio,
+  packaging,
+  proto-plus,
+  protobuf,
+  shapely,
+}:
+
+buildPythonPackage rec {
+  pname = "google-cloud-aiplatform";
+  version = "1.98.0";
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "python-aiplatform";
+    tag = "v${version}";
+    hash = "sha256-qy83UljhUCKfplE3mgy83Se3JT9Mn/C8v1uhpdSB9+8=";
+  };
+
+  dependencies = [
+    google-api-core
+    google-auth
+    google-cloud-core
+    google-cloud-storage_2_19
+    google-cloud-bigquery
+    google-cloud-resource-manager
+    grpcio
+    packaging
+    proto-plus
+    protobuf
+    shapely
+  ];
+
+  pythonImportsCheck = [ "google.cloud.aiplatform" ];
+
+  meta = with lib; {
+    description = "A Python SDK for Vertex AI, a fully managed, end-to-end platform for data science and machine learning.";
+    homepage = "https://github.com/googleapis/python-aiplatform";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ RajwolChapagain ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7343979674d3..32cfe22ec100 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5856,6 +5856,8 @@ self: super: with self; {
     callPackage ../development/python-modules/google-cloud-access-context-manager
       { };
 
+  google-cloud-aiplatform = callPackage ../development/python-modules/google-cloud-aiplatform { };
+
   google-cloud-appengine-logging =
     callPackage ../development/python-modules/google-cloud-appengine-logging
       { };
