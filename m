From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.pytest-kafka: init at 0.8.1
Date: Wed, 02 Apr 2025 17:42:23 +0000
Message-ID: <395541.patch.f280136abd63@nixpkgs.nixlore.dev>
In-Reply-To: <395541@nixpkgs.nixlore.dev>
References: <395541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395541/commits/f280136abd6331ff777038de5e92fffd05059913
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-kafka/default.nix   | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-kafka/default.nix

diff --git a/pkgs/development/python-modules/pytest-kafka/default.nix b/pkgs/development/python-modules/pytest-kafka/default.nix
new file mode 100644
index 000000000000..ee4c323e8cef
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-kafka/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  setuptools,
+  kafka-python-ng,
+  port-for,
+  pytest,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-kafka";
+  version = "0.8.1";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "karolinepauls";
+    repo = "pytest-kafka";
+    tag = "v${version}";
+    hash = "sha256-OR8SpNswbPOVtAcFuZgrZJR5K6wPb1TS5leybKWr3zY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    kafka-python-ng
+    port-for
+    pytest
+  ];
+
+  pythonImportsCheck = [ "pytest_kafka" ];
+
+  # Tests depends on a kafka server running
+  doCheck = false;
+
+  meta = {
+    description = "Pytest fixture factories for Zookeeper, Kafka server and Kafka consumer";
+    homepage = "https://gitlab.com/karolinepauls/pytest-kafka";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56661809a70e..312d2cfa7213 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13543,6 +13543,8 @@ self: super: with self; {
 
   pytest-jupyter = callPackage ../development/python-modules/pytest-jupyter { };
 
+  pytest-kafka = callPackage ../development/python-modules/pytest-kafka { };
+
   pytest-lazy-fixture = callPackage ../development/python-modules/pytest-lazy-fixture { };
 
   pytest-lazy-fixtures = callPackage ../development/python-modules/pytest-lazy-fixtures { };
