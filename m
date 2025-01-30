From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] parallel-ssh: init at 2.13.0
Date: Thu, 30 Jan 2025 22:45:45 +0000
Message-ID: <378144.patch.05ebb3676cef@nixpkgs.nixlore.dev>
In-Reply-To: <378144@nixpkgs.nixlore.dev>
References: <378144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378144/commits/05ebb3676cefd1c8517286ae4730417e71d6c4d3
X-GitHub-Login: coat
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
index c50dd12d9048..f5fc32af04ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10034,6 +10034,8 @@ self: super: with self; {
 
   paragraphs = callPackage ../development/python-modules/paragraphs { };
 
+  parallel-ssh = callPackage ../development/python-modules/parallel-ssh { };
+
   param = callPackage ../development/python-modules/param { };
 
   parameter-expansion-patched = callPackage ../development/python-modules/parameter-expansion-patched { };
