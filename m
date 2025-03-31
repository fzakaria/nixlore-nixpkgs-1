From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python312Packages.swh-scheduler: init at 3.1.0
Date: Mon, 31 Mar 2025 16:37:26 +0000
Message-ID: <394954.patch.673b83cc7334@nixpkgs.nixlore.dev>
In-Reply-To: <394954@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954/commits/673b83cc7334ee761474b01bc06ee420b3311dc6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swh/package.nix               |  1 +
 .../python-modules/swh-scheduler/default.nix  | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/python-modules/swh-scheduler/default.nix

diff --git a/pkgs/by-name/sw/swh/package.nix b/pkgs/by-name/sw/swh/package.nix
index d17d5d6aee7c..96561b1c703b 100644
--- a/pkgs/by-name/sw/swh/package.nix
+++ b/pkgs/by-name/sw/swh/package.nix
@@ -6,6 +6,7 @@
     python3Packages.swh-model
     python3Packages.swh-objstorage
     python3Packages.swh-scanner
+    python3Packages.swh-scheduler
     python3Packages.swh-storage
     python3Packages.swh-web-client
   ],
diff --git a/pkgs/development/python-modules/swh-scheduler/default.nix b/pkgs/development/python-modules/swh-scheduler/default.nix
new file mode 100644
index 000000000000..349383c72de4
--- /dev/null
+++ b/pkgs/development/python-modules/swh-scheduler/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  setuptools,
+  setuptools-scm,
+  celery,
+  flask,
+  humanize,
+  importlib-metadata,
+  pika,
+  psycopg,
+  tabulate,
+  swh-storage,
+  plotille,
+  postgresql,
+  postgresqlTestHook,
+  pytestCheckHook,
+  pytest-mock,
+  pytest-postgresql,
+  pytest-shared-session-scope,
+  pytest-xdist,
+  requests-mock,
+  simpy,
+  swh-journal,
+  types-python-dateutil,
+  types-pyyaml,
+  types-requests,
+}:
+
+buildPythonPackage rec {
+  pname = "swh-scheduler";
+  version = "3.1.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.softwareheritage.org";
+    group = "swh";
+    owner = "devel";
+    repo = "swh-scheduler";
+    tag = "v${version}";
+    hash = "sha256-YpMHeZVHK8IPIiuBaPNR0D/yB9lIQ3DK7NEAiBmjWpA=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    celery
+    flask
+    humanize
+    importlib-metadata
+    pika
+    psycopg
+    tabulate
+    swh-storage
+  ];
+
+  pythonImportsCheck = [ "swh.scheduler" ];
+
+  nativeCheckInputs = [
+    plotille
+    postgresql
+    postgresqlTestHook
+    pytestCheckHook
+    pytest-mock
+    pytest-postgresql
+    pytest-shared-session-scope
+    pytest-xdist
+    requests-mock
+    simpy
+    swh-journal
+    types-python-dateutil
+    types-pyyaml
+    types-requests
+  ];
+
+  disabledTests = [ "test_setup_log_handler_with_env_configuration" ];
+
+  meta = {
+    description = "Job scheduler for the Software Heritage project";
+    homepage = "https://gitlab.softwareheritage.org/swh/devel/swh-scheduler";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51bce94ab387..4fde03c3b1f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16675,6 +16675,8 @@ self: super: with self; {
 
   swh-scanner = callPackage ../development/python-modules/swh-scanner { };
 
+  swh-scheduler = callPackage ../development/python-modules/swh-scheduler { };
+
   swh-storage = callPackage ../development/python-modules/swh-storage { };
 
   swh-web-client = callPackage ../development/python-modules/swh-web-client { };
