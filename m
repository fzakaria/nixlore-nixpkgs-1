From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassandraTestHook: init
Date: Tue, 01 Apr 2025 12:04:01 +0000
Message-ID: <395157.patch.144d770e5cd6@nixpkgs.nixlore.dev>
In-Reply-To: <395157@nixpkgs.nixlore.dev>
References: <395157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395157/commits/144d770e5cd64976aa0cd65509b3d72e06dc481f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cassandraTestHook/cassandra-test-hook.sh  | 92 +++++++++++++++++++
 pkgs/by-name/ca/cassandraTestHook/package.nix | 13 +++
 pkgs/by-name/ca/cassandraTestHook/test.nix    | 26 ++++++
 3 files changed, 131 insertions(+)
 create mode 100644 pkgs/by-name/ca/cassandraTestHook/cassandra-test-hook.sh
 create mode 100644 pkgs/by-name/ca/cassandraTestHook/package.nix
 create mode 100644 pkgs/by-name/ca/cassandraTestHook/test.nix

diff --git a/pkgs/by-name/ca/cassandraTestHook/cassandra-test-hook.sh b/pkgs/by-name/ca/cassandraTestHook/cassandra-test-hook.sh
new file mode 100644
index 000000000000..a4ffaf1dbb24
--- /dev/null
+++ b/pkgs/by-name/ca/cassandraTestHook/cassandra-test-hook.sh
@@ -0,0 +1,92 @@
+preCheckHooks+=('cassandraStart')
+postCheckHooks+=('cassandraStop')
+
+cassandraStart() {
+    HOME="$NIX_BUILD_TOP/.home"
+
+    if ! type cassandra >/dev/null; then
+        echo >&2 'cassandra not found. Did you add cassandra to the nativeCheckInputs?'
+        false
+    fi
+
+    # Set default environment variables
+    if [[ "${CASSANDRA_DATA_DIR:-}" == "" ]]; then
+        CASSANDRA_DATA_DIR="$NIX_BUILD_TOP/cassandra_data"
+    fi
+    export CASSANDRA_DATA_DIR
+
+    if [[ "${CASSANDRA_CONF_DIR:-}" == "" ]]; then
+        CASSANDRA_CONF_DIR="$NIX_BUILD_TOP/cassandra_conf"
+    fi
+    export CASSANDRA_CONF_DIR
+
+    if [[ "${CASSANDRA_LOG_DIR:-}" == "" ]]; then
+        CASSANDRA_LOG_DIR="$NIX_BUILD_TOP/cassandra_log"
+    fi
+    export CASSANDRA_LOG_DIR
+
+    mkdir -p "$CASSANDRA_DATA_DIR" "$CASSANDRA_CONF_DIR" "$CASSANDRA_LOG_DIR"
+
+    cat >"$CASSANDRA_CONF_DIR/cassandra.yaml" <<EOF
+    cluster_name: 'TestCluster'
+    num_tokens: 1
+
+    listen_address: 127.0.0.1
+    rpc_address: 127.0.0.1
+    broadcast_rpc_address: 127.0.0.1
+
+    data_file_directories:
+    - ${CASSANDRA_DATA_DIR}/data
+    commitlog_directory: ${CASSANDRA_DATA_DIR}/commitlog
+    saved_caches_directory: ${CASSANDRA_DATA_DIR}/saved_caches
+    hints_directory: ${CASSANDRA_DATA_DIR}/hints
+
+    start_native_transport: true
+    native_transport_port: 9042
+    storage_port: 7000
+    ssl_storage_port: 7001
+
+    authenticator: AllowAllAuthenticator
+    authorizer: AllowAllAuthorizer
+    role_manager: CassandraRoleManager
+
+    seed_provider:
+        - class_name: org.apache.cassandra.locator.SimpleSeedProvider
+          parameters:
+            - seeds: "127.0.0.1"
+
+    endpoint_snitch: SimpleSnitch
+
+    # Required directive
+    commitlog_sync: periodic
+    commitlog_sync_period_in_ms: 10000
+    partitioner: org.apache.cassandra.dht.Murmur3Partitioner
+EOF
+
+    echo "starting cassandra"
+    cassandra -f -Dcassandra.config=file://$CASSANDRA_CONF_DIR/cassandra.yaml
+    CASSANDRA_PID=$!
+    export CASSANDRA_PID
+
+    echo 'waiting for cassandra to be available'
+    for i in {1..30}; do
+        if cqlsh -e 'DESCRIBE KEYSPACES' 127.0.0.1 2>/dev/null; then
+            echo "Cassandra is ready"
+            break
+        fi
+        sleep 1
+    done
+
+    if [[ "${cassandraTestSetupCommands:-}" != "" ]]; then
+        echo 'setting up cassandra'
+        eval "$cassandraTestSetupCommands"
+    fi
+
+    runHook cassandraTestSetupPost
+}
+
+cassandraStop() {
+    echo 'stopping cassandra'
+    kill "$CASSANDRA_PID"
+    wait "$CASSANDRA_PID" 2>/dev/null || true
+}
diff --git a/pkgs/by-name/ca/cassandraTestHook/package.nix b/pkgs/by-name/ca/cassandraTestHook/package.nix
new file mode 100644
index 000000000000..1ea73650c82c
--- /dev/null
+++ b/pkgs/by-name/ca/cassandraTestHook/package.nix
@@ -0,0 +1,13 @@
+{
+  callPackage,
+  makeSetupHook,
+  stdenv,
+}:
+
+makeSetupHook {
+  name = "cassandra-test-hook";
+  passthru.tests = {
+    simple = callPackage ./test.nix { };
+  };
+  meta.broken = stdenv.hostPlatform.isDarwin;
+} ./cassandra-test-hook.sh
diff --git a/pkgs/by-name/ca/cassandraTestHook/test.nix b/pkgs/by-name/ca/cassandraTestHook/test.nix
new file mode 100644
index 000000000000..2eaf78e55bbf
--- /dev/null
+++ b/pkgs/by-name/ca/cassandraTestHook/test.nix
@@ -0,0 +1,26 @@
+{
+  cassandra,
+  cassandraTestHook,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  name = "cassandra-test-hook-test";
+  buildInputs = [ cassandraTestHook ];
+  nativeCheckInputs = [ cassandra ];
+  dontUnpack = true;
+  doCheck = true;
+  cassandraTestSetupPost = ''
+    TEST_POST_HOOK_RAN=1
+  '';
+  checkPhase = ''
+    runHook preCheck
+    cqlsh -e "CREATE KEYSPACE IF NOT EXISTS testks WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1}; USE testks; CREATE TABLE IF NOT EXISTS hello (id UUID PRIMARY KEY, message TEXT); INSERT INTO hello (id, message) VALUES (uuid(), 'it ' + 'worked'); SELECT * FROM hello;" 127.0.0.1
+    TEST_RAN=1
+    runHook postCheck
+  '';
+  installPhase = ''
+    [[ $TEST_RAN == 1 && $TEST_POST_HOOK_RAN == 1 ]]
+    touch $out
+  '';
+}
