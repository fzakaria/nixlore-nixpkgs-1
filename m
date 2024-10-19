From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patroni: move to by-name and add updateScript
Date: Sat, 19 Oct 2024 03:42:14 +0000
Message-ID: <349685.patch.dc388874e2c9@nixpkgs.nixlore.dev>
In-Reply-To: <349685@nixpkgs.nixlore.dev>
References: <349685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349685/commits/dc388874e2c998c34d6e86107b74926502b28532
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/patroni/package.nix  | 64 ++++++++++++++++++++++++++++
 pkgs/servers/sql/patroni/default.nix | 61 --------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 64 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/pa/patroni/package.nix
 delete mode 100644 pkgs/servers/sql/patroni/default.nix

diff --git a/pkgs/by-name/pa/patroni/package.nix b/pkgs/by-name/pa/patroni/package.nix
new file mode 100644
index 000000000000..526ba2aa87f7
--- /dev/null
+++ b/pkgs/by-name/pa/patroni/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+, nixosTests
+, nix-update-script
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "patroni";
+  version = "4.0.2";
+
+  src = fetchFromGitHub {
+    owner = "zalando";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-ykTg5Zd4dU1D6dnj6QbNfGUXrSteKrQjV2hpIPhXGLU=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    boto3
+    click
+    consul
+    dnspython
+    kazoo
+    kubernetes
+    prettytable
+    psutil
+    psycopg2
+    pysyncobj
+    python-dateutil
+    python-etcd
+    pyyaml
+    tzlocal
+    urllib3
+    ydiff
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    flake8
+    mock
+    pytestCheckHook
+    pytest-cov
+    requests
+  ];
+
+  # Fix tests by preventing them from writing to /homeless-shelter.
+  preCheck = "export HOME=$(mktemp -d)";
+
+  pythonImportsCheck = [ "patroni" ];
+
+  passthru = {
+    tests.patroni = nixosTests.patroni;
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    homepage = "https://patroni.readthedocs.io/en/latest/";
+    description = "Template for PostgreSQL HA with ZooKeeper, etcd or Consul";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = teams.deshaw.members;
+  };
+}
diff --git a/pkgs/servers/sql/patroni/default.nix b/pkgs/servers/sql/patroni/default.nix
deleted file mode 100644
index 19739f2bcca2..000000000000
--- a/pkgs/servers/sql/patroni/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib
-, pythonPackages
-, fetchFromGitHub
-, nixosTests
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "patroni";
-  version = "4.0.2";
-
-  src = fetchFromGitHub {
-    owner = "zalando";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-ykTg5Zd4dU1D6dnj6QbNfGUXrSteKrQjV2hpIPhXGLU=";
-  };
-
-  propagatedBuildInputs = with pythonPackages; [
-    boto3
-    click
-    consul
-    dnspython
-    kazoo
-    kubernetes
-    prettytable
-    psutil
-    psycopg2
-    pysyncobj
-    python-dateutil
-    python-etcd
-    pyyaml
-    tzlocal
-    urllib3
-    ydiff
-  ];
-
-  nativeCheckInputs = with pythonPackages; [
-    flake8
-    mock
-    pytestCheckHook
-    pytest-cov
-    requests
-  ];
-
-  # Fix tests by preventing them from writing to /homeless-shelter.
-  preCheck = "export HOME=$(mktemp -d)";
-
-  pythonImportsCheck = [ "patroni" ];
-
-  passthru.tests = {
-    patroni = nixosTests.patroni;
-  };
-
-  meta = with lib; {
-    homepage = "https://patroni.readthedocs.io/en/latest/";
-    description = "Template for PostgreSQL HA with ZooKeeper, etcd or Consul";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = teams.deshaw.members;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 274e605967cb..5ce611d530dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24865,8 +24865,6 @@ with pkgs;
 
   vmfs-tools = callPackage ../tools/filesystems/vmfs-tools { };
 
-  patroni = callPackage ../servers/sql/patroni { pythonPackages = python3Packages; };
-
   pgbouncer = callPackage ../servers/sql/pgbouncer { };
 
   pgcat = callPackage ../servers/sql/pgcat {};
