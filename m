From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.swh-graph: init at 6.7.1
Date: Thu, 03 Apr 2025 06:54:33 +0000
Message-ID: <395678.patch.05df9233ceef@nixpkgs.nixlore.dev>
In-Reply-To: <395678@nixpkgs.nixlore.dev>
References: <395678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395678/commits/05df9233ceef880eb77f6de920f8f8b57e81089c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-graph/default.nix      | 115 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 117 insertions(+)
 create mode 100644 pkgs/development/python-modules/swh-graph/default.nix

diff --git a/pkgs/development/python-modules/swh-graph/default.nix b/pkgs/development/python-modules/swh-graph/default.nix
new file mode 100644
index 000000000000..854e01887b5c
--- /dev/null
+++ b/pkgs/development/python-modules/swh-graph/default.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  setuptools,
+  setuptools-scm,
+  rustPlatform,
+  openssl,
+  pkg-config,
+  aiohttp,
+  boto3,
+  click,
+  py4j,
+  psutil,
+  protobuf,
+  grpcio-tools,
+  mypy-protobuf,
+  swh-core,
+  swh-model,
+  flask,
+  msgpack,
+  pytestCheckHook,
+  pytest-postgresql,
+  pytest-shared-session-scope,
+  pytest-xdist,
+  swh-storage,
+  pkgs,
+}:
+
+let
+  version = "6.7.1";
+
+  swh-graph-rust = rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "swh-graph-rust";
+    inherit version;
+
+    src = fetchFromGitLab {
+      domain = "gitlab.softwareheritage.org";
+      group = "swh";
+      owner = "devel";
+      repo = "swh-graph";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-4VeveNEBdCKiam8PbufyyiTNIbZJr6YUkd9utQS+mD4=";
+    };
+
+    nativeBuildInputs = [
+      pkg-config
+      rustPlatform.bindgenHook
+    ];
+
+    buildInputs = [
+      openssl
+      protobuf
+    ];
+
+    useFetchCargoVendor = true;
+    cargoHash = "sha256-veB2CrzT0U5zcggY9oZYkaoXBkDnKtJS8aZBAPvZkoQ=";
+
+    cargoTestFlags = [ "--workspace" ];
+  });
+in
+buildPythonPackage rec {
+  pname = "swh-graph";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.softwareheritage.org";
+    group = "swh";
+    owner = "devel";
+    repo = "swh-graph";
+    tag = "v${version}";
+    hash = "sha256-4VeveNEBdCKiam8PbufyyiTNIbZJr6YUkd9utQS+mD4=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    aiohttp
+    boto3
+    click
+    py4j
+    psutil
+    protobuf
+    grpcio-tools
+    mypy-protobuf
+    swh-core
+    swh-model
+    swh-graph-rust
+  ];
+
+  pythonImportsCheck = [ "swh.graph" ];
+
+  nativeCheckInputs = [
+    flask
+    msgpack
+    pytestCheckHook
+    pytest-postgresql
+    pytest-shared-session-scope
+    pytest-xdist
+    swh-graph-rust
+    swh-storage
+    pkgs.zstd
+  ];
+
+  meta = {
+    description = "Tooling and services providing fast access to the graph representation of the Software Heritage archive";
+    homepage = "https://gitlab.softwareheritage.org/swh/devel/swh-graph";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d1b37581114..664ef90bf0e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16679,6 +16679,8 @@ self: super: with self; {
 
   swh-export = callPackage ../development/python-modules/swh-export { };
 
+  swh-graph = callPackage ../development/python-modules/swh-graph { };
+
   swh-journal = callPackage ../development/python-modules/swh-journal { };
 
   swh-model = callPackage ../development/python-modules/swh-model { };
