From: "Stefan" <stefan@eu90h.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.google-cloud-discoveryengine: init at 0.13.9
Date: Fri, 13 Jun 2025 17:48:35 +0000
Message-ID: <416506.patch.b5d4a5e8b5dc@nixpkgs.nixlore.dev>
In-Reply-To: <416506@nixpkgs.nixlore.dev>
References: <416506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416506/commits/b5d4a5e8b5dcc2cb7b15907231246015d7399880
X-GitHub-Login: eu90h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-discoveryengine/default.nix  | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-cloud-discoveryengine/default.nix

diff --git a/pkgs/development/python-modules/google-cloud-discoveryengine/default.nix b/pkgs/development/python-modules/google-cloud-discoveryengine/default.nix
new file mode 100644
index 000000000000..00945a6a1181
--- /dev/null
+++ b/pkgs/development/python-modules/google-cloud-discoveryengine/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # dependencies
+  google-api-core,
+  google-auth,
+  grpc,
+  proto-plus,
+  protobuf,
+  setuptools,
+
+  # tests
+  pytest-grpc,
+  pytestCheckHook,
+
+  # passthru
+  gitUpdater,
+}:
+
+buildPythonPackage rec {
+  pname = "google-cloud-discoveryengine";
+  version = "0.13.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "google-cloud-python";
+    tag = "google-cloud-discoveryengine-v${version}";
+    hash = "sha256-GfyXhgz04E8RkExawkWKrCyCvZ/YRRN2goqZV3eybP8=";
+  };
+
+  sourceRoot = "${src.name}/packages/google-cloud-discoveryengine";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    google-api-core
+    google-auth
+    grpc
+    proto-plus
+    protobuf
+  ];
+
+  nativeCheckInputs = [
+    pytest-grpc
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "tests/unit" ];
+
+  pythonImportsCheck = [ "google.cloud.discoveryengine_v1" ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "google-cloud-discoveryengine-v";
+  };
+
+  meta = {
+    changelog = "https://github.com/googleapis/google-cloud-python/releases/tag/${src.tag}";
+    description = "Python Client for Google Cloud Discovery Engine API";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-discoveryengine";
+    license = lib.licenses.asl20;
+    maintainers = [
+      lib.maintainers.eu90h
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35539f3ee485..f536b49ead40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5882,6 +5882,10 @@ self: super: with self; {
 
   google-cloud-datastore = callPackage ../development/python-modules/google-cloud-datastore { };
 
+  google-cloud-discoveryengine =
+    callPackage ../development/python-modules/google-cloud-discoveryengine
+      { };
+
   google-cloud-dlp = callPackage ../development/python-modules/google-cloud-dlp { };
 
   google-cloud-dns = callPackage ../development/python-modules/google-cloud-dns { };
