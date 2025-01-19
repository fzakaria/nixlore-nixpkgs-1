From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] parallel-ssh: init at 2.13.0
Date: Sun, 19 Jan 2025 20:19:41 +0000
Message-ID: <375143.patch.3c325aadc784@nixpkgs.nixlore.dev>
In-Reply-To: <375143@nixpkgs.nixlore.dev>
References: <375143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375143/commits/3c325aadc78407cb5b00d346914b925c2efa5ebd
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/parallel-ssh/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/parallel-ssh/default.nix

diff --git a/pkgs/development/python-modules/parallel-ssh/default.nix b/pkgs/development/python-modules/parallel-ssh/default.nix
new file mode 100644
index 000000000000..107d5548d9cf
--- /dev/null
+++ b/pkgs/development/python-modules/parallel-ssh/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  gevent,
+  ssh-python,
+  ssh2-python,
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "parallel-ssh";
+  version = "2.13.0";
+
+  src = fetchFromGitHub {
+    owner = "ParallelSSH";
+    repo = "parallel-ssh";
+    tag = version;
+    hash = "sha256-J/rwlJ9BOcENngIVz5cU+uA34hEEw7QsgsPnpNbbZbk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    gevent
+    ssh-python
+    ssh2-python
+  ];
+
+  pythonImportsCheck = [ "pssh" ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  meta = {
+    description = "Asynchronous parallel SSH client library";
+    homepage = "https://github.com/ParallelSSH/parallel-ssh";
+    changelog = "https://github.com/ParallelSSH/parallel-ssh/blob/${version}/Changelog.rst";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ infinidoge ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3effa07a7a18..8617a3a48c12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10020,6 +10020,8 @@ self: super: with self; {
 
   paragraphs = callPackage ../development/python-modules/paragraphs { };
 
+  parallel-ssh = callPackage ../development/python-modules/parallel-ssh { };
+
   param = callPackage ../development/python-modules/param { };
 
   parameter-expansion-patched = callPackage ../development/python-modules/parameter-expansion-patched { };
