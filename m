From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysqlTestHook: init
Date: Thu, 23 Nov 2023 16:27:43 +0000
Message-ID: <269457.patch.9e58d51869d9@nixpkgs.nixlore.dev>
In-Reply-To: <269457@nixpkgs.nixlore.dev>
References: <269457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269457/commits/9e58d51869d9d8f1044f1e00c0e3bc4a1ae0e4af
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/mysql-test-hook.section.md          | 52 ++++++++++++++++
 .../setup-hooks/mysql-test-hook/default.nix   |  8 +++
 .../mysql-test-hook/mysql-test-hook.sh        | 62 +++++++++++++++++++
 .../setup-hooks/mysql-test-hook/test.nix      | 30 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 154 insertions(+)
 create mode 100644 doc/hooks/mysql-test-hook.section.md
 create mode 100644 pkgs/build-support/setup-hooks/mysql-test-hook/default.nix
 create mode 100644 pkgs/build-support/setup-hooks/mysql-test-hook/mysql-test-hook.sh
 create mode 100644 pkgs/build-support/setup-hooks/mysql-test-hook/test.nix

diff --git a/doc/hooks/mysql-test-hook.section.md b/doc/hooks/mysql-test-hook.section.md
new file mode 100644
index 000000000000..78c1988b418e
--- /dev/null
+++ b/doc/hooks/mysql-test-hook.section.md
@@ -0,0 +1,52 @@
+
+# `mysqlTestHook` {#sec-mysqlTestHook}
+
+This hook starts a MariaDB server during the `checkPhase`. Example:
+
+```nix
+{ stdenv, mariadb, mysqlTestHook }:
+stdenv.mkDerivation {
+
+  # ...
+
+  nativeCheckInputs = [
+    mariadb
+    mysqlTestHook
+  ];
+}
+```
+
+If you use a custom `checkPhase`, remember to add the `runHook` calls:
+```nix
+  checkPhase ''
+    runHook preCheck
+
+    # ... your tests
+
+    runHook postCheck
+  ''
+```
+
+## Variables {#sec-mysqlTestHook-variables}
+
+The hook logic will read a number of variables and set them to a default value if unset or empty.
+
+Exported variables:
+
+ - `MYSQL_DATADIR`: location of server files.
+ - `MYSQL_UNIX_PORT`: location of UNIX domain socket directory; the default for localhost connections.
+ - `MYSQL_USER`: user to create / log in with, default: `test_user`.
+ - `MYSQL_DATABASE`: database name, default: `test_db`.
+
+Bash-only variables:
+
+ - `mysqlTestUserOptions`: SQL options to use when creating the `$MYSQL_USER` user. Example: `"IDENTIFIED BY 'password'"`
+ - `mysqlTestSetupSQL`: SQL commands to run as database administrator after startup, default: statements that create `$MYSQL_USER` and `$MYSQL_DATABASE`.
+ - `mysqlTestSetupCommands`: bash commands to run after database start, defaults to running `$mysqlTestSetupSQL` as database administrator.
+ - `mysqlStartCommands`: defaults to `mysqld`.
+
+## Hooks {#sec-mysqlTestHook-hooks}
+
+A number of additional hooks are ran in mysqlTestHook
+
+ - `mysqlTestSetupPost`: ran after mysql has been set up.
diff --git a/pkgs/build-support/setup-hooks/mysql-test-hook/default.nix b/pkgs/build-support/setup-hooks/mysql-test-hook/default.nix
new file mode 100644
index 000000000000..6b0c96e36c20
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/mysql-test-hook/default.nix
@@ -0,0 +1,8 @@
+{ callPackage, makeSetupHook }:
+
+makeSetupHook {
+  name = "mysql-test-hook";
+  passthru.tests = {
+    simple = callPackage ./test.nix { };
+  };
+} ./mysql-test-hook.sh
diff --git a/pkgs/build-support/setup-hooks/mysql-test-hook/mysql-test-hook.sh b/pkgs/build-support/setup-hooks/mysql-test-hook/mysql-test-hook.sh
new file mode 100644
index 000000000000..d2cb338b7b46
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/mysql-test-hook/mysql-test-hook.sh
@@ -0,0 +1,62 @@
+preCheckHooks+=('mysqlStart')
+postCheckHooks+=('mysqlStop')
+
+
+mysqlStart() {
+  if [[ "${MYSQL_DATADIR:-}" == "" ]]; then
+    MYSQL_DATADIR="$NIX_BUILD_TOP/mysql"
+  fi
+
+  if [[ "${MYSQL_UNIX_PORT:-}" == "" ]]; then
+    mkdir -p "$NIX_BUILD_TOP/tmp"
+    MYSQL_UNIX_PORT="$NIX_BUILD_TOP/tmp/mysql.sock"
+  fi
+  export MYSQL_UNIX_PORT
+
+  if [[ "${MYSQL_USER:-}" == "" ]]; then
+    MYSQL_USER="test_user"
+  fi
+  export MYSQL_USER
+
+  if [[ "${MYSQL_DATABASE:-}" == "" ]]; then
+    MYSQL_DATABASE="test_db"
+  fi
+  export MYSQL_DATABASE
+
+  if [[ "${mysqlTestSetupSQL:-}" == "" ]]; then
+    mysqlTestSetupSQL="$(cat <<EOF
+      CREATE USER $MYSQL_USER $mysqlTestUserOptions;
+      CREATE DATABASE $MYSQL_DATABASE;
+      GRANT ALL PRIVILEGES ON $MYSQL_DATABASE.* to $MYSQL_USER;
+      FLUSH PRIVILEGES;
+EOF
+    )"
+  fi
+
+  if [[ "${mysqlTestSetupCommands:-}" == "" ]]; then
+    mysqlTestSetupCommands='echo "$mysqlTestSetupSQL" | mysql'
+  fi
+
+  if ! type mysql_install_db >/dev/null; then
+    echo >&2 'mysql_install_db not found. Did you add mariadb to the nativeCheckInputs?'
+    false
+  fi
+  echo 'initializing mysql'
+  mysql_install_db --datadir="$MYSQL_DATADIR" --user="$(id -u -n)"
+
+  echo 'starting mysql'
+  eval "${mysqlStartCommands:-mysqld --datadir="$MYSQL_DATADIR" --socket="$MYSQL_UNIX_PORT"}" &
+  while ! test -S "$MYSQL_UNIX_PORT"; do
+      sleep 1
+  done
+
+  echo 'setting up mysql'
+  eval "$mysqlTestSetupCommands"
+
+  runHook mysqlTestSetupPost
+}
+
+mysqlStop() {
+  echo 'stopping mysql'
+  mysqladmin shutdown
+}
diff --git a/pkgs/build-support/setup-hooks/mysql-test-hook/test.nix b/pkgs/build-support/setup-hooks/mysql-test-hook/test.nix
new file mode 100644
index 000000000000..223a4429f40a
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/mysql-test-hook/test.nix
@@ -0,0 +1,30 @@
+{ mariadb, mysqlTestHook, stdenv }:
+
+stdenv.mkDerivation {
+  name = "mysql-test-hook-test";
+  buildInputs = [ mysqlTestHook ];
+  nativeCheckInputs = [ mariadb ];
+  dontUnpack = true;
+  doCheck = true;
+  passAsFile = ["sql"];
+  sql = ''
+    CREATE TABLE hello (
+      message text
+    );
+    INSERT INTO hello VALUES ('it worked');
+    SELECT * FROM hello;
+  '';
+  mysqlTestSetupPost = ''
+    TEST_POST_HOOK_RAN=1
+  '';
+  checkPhase = ''
+    runHook preCheck
+    cat $sqlPath | mysql $MYSQL_DATABASE | grep 'it worked'
+    TEST_RAN=1
+    runHook postCheck
+  '';
+  installPhase = ''
+    [[ $TEST_RAN == 1 && $TEST_POST_HOOK_RAN == 1 ]]
+    touch $out
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11769b120333..a52cdb6f47f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26937,6 +26937,8 @@ with pkgs;
   mariadb = mariadb_1011;
   mariadb-embedded = mariadb.override { withEmbedded = true; };
 
+  mysqlTestHook = callPackage ../build-support/setup-hooks/mysql-test-hook { };
+
   mongodb = hiPrio mongodb-6_0;
 
   mongodb-4_4 = callPackage ../servers/nosql/mongodb/4.4.nix {
