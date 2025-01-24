From: "Adrien Lemaire" <lemaire.adrien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-documentai: init at 3.1.0
Date: Fri, 24 Jan 2025 14:06:40 +0000
Message-ID: <376392.patch.fcf82f790ff4@nixpkgs.nixlore.dev>
In-Reply-To: <376392@nixpkgs.nixlore.dev>
References: <376392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376392/commits/fcf82f790ff42e8e9f5d74936bf9026245fa534e
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../google-cloud-documentai/default.nix       | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-cloud-documentai/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a26e5c1c7106..807c470512f4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -632,6 +632,12 @@
     githubId = 25004152;
     name = "Adrian Gunnar Lauterer";
   };
+  AdrienLemaire = {
+    email = "lemaire.adrien@gmail.com";
+    github = "AdrienLemaire";
+    githubId = 260983;
+    name = "Adrien Lemaire";
+  };
   AdsonCicilioti = {
     name = "Adson Cicilioti";
     email = "adson.cicilioti@live.com";
diff --git a/pkgs/development/python-modules/google-cloud-documentai/default.nix b/pkgs/development/python-modules/google-cloud-documentai/default.nix
new file mode 100644
index 000000000000..70def1180064
--- /dev/null
+++ b/pkgs/development/python-modules/google-cloud-documentai/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  google-api-core,
+  google-cloud-testutils,
+  mock,
+  proto-plus,
+  protobuf,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "google-cloud-documentai";
+  version = "3.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "google_cloud_documentai";
+    inherit version;
+    hash = "sha256-exVhde/pnMT6r8gb7v5KeGf9VLgnulykDH6PfZzUtSU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    # https://github.com/googleapis/google-cloud-python/blob/google-cloud-documentai-v3.1.0/packages/google-cloud-documentai/setup.py
+    google-api-core
+    proto-plus
+    protobuf
+  ] ++ google-api-core.optional-dependencies.grpc;
+
+  nativeCheckInputs = [
+    google-cloud-testutils
+    mock
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [
+    # https://github.com/googleapis/google-cloud-python/tree/google-cloud-documentai-v3.1.0/packages/google-cloud-documentai/docs
+    "google.cloud.documentai"
+    "google.cloud.documentai_v1"
+    "google.cloud.documentai_v1beta3"
+  ];
+
+  meta = {
+    description = "Google Cloud DocumentAI API client library";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-documentai";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-documentai-v${version}/packages/google-cloud-documentai/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ AdrienLemaire ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff3cd8bb7b51..7b76e42eaa2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5404,6 +5404,8 @@ self: super: with self; {
 
   google-cloud-dns = callPackage ../development/python-modules/google-cloud-dns { };
 
+  google-cloud-documentai = callPackage ../development/python-modules/google-cloud-documentai { };
+
   google-cloud-error-reporting = callPackage ../development/python-modules/google-cloud-error-reporting { };
 
   google-cloud-firestore = callPackage ../development/python-modules/google-cloud-firestore { };
