From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.azure-kusto-ingest: init at 4.6.1
Date: Tue, 26 Nov 2024 22:25:12 +0000
Message-ID: <359438.patch.4cdafcf6917d@nixpkgs.nixlore.dev>
In-Reply-To: <359438@nixpkgs.nixlore.dev>
References: <359438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359438/commits/4cdafcf6917d21e8a2feb5f08af541e6db8607d0
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-kusto-ingest/default.nix            | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-kusto-ingest/default.nix

diff --git a/pkgs/development/python-modules/azure-kusto-ingest/default.nix b/pkgs/development/python-modules/azure-kusto-ingest/default.nix
new file mode 100644
index 000000000000..d5572fbbf56e
--- /dev/null
+++ b/pkgs/development/python-modules/azure-kusto-ingest/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  azure-kusto-data,
+  azure-storage-blob,
+  azure-storage-queue,
+  tenacity,
+  pandas,
+}:
+
+buildPythonPackage rec {
+  pname = "azure-kusto-ingest";
+  version = "4.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "azure-kusto-python";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-rm8G3/WAUlK1/80uk3uiTqDA5hUIr+VVZEmPe0mYBjI=";
+  };
+
+  sourceRoot = "${src.name}/azure-kusto-ingest";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    azure-kusto-data
+    azure-storage-blob
+    azure-storage-queue
+    tenacity
+  ];
+
+  optional-dependencies = {
+    pandas = [ pandas ];
+  };
+
+  # Tests require secret connection strings
+  # and a network connection.
+  doCheck = false;
+
+  pythonImportsCheck = [ "azure.kusto.ingest" ];
+
+  meta = {
+    changelog = "https://github.com/Azure/azure-kusto-python/releases/tag/v${version}";
+    description = "Kusto Ingest Client";
+    homepage = "https://github.com/Azure/azure-kusto-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aef0f7af1639..76bba7d6c270 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1175,6 +1175,8 @@ self: super: with self; {
 
   azure-kusto-data = callPackage ../development/python-modules/azure-kusto-data { };
 
+  azure-kusto-ingest = callPackage ../development/python-modules/azure-kusto-ingest { };
+
   azure-loganalytics = callPackage ../development/python-modules/azure-loganalytics { };
 
   azure-mgmt-advisor = callPackage ../development/python-modules/azure-mgmt-advisor { };
