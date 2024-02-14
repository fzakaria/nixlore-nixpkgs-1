From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/etcd: enable aarch64-linux
Date: Wed, 14 Feb 2024 14:59:51 +0000
Message-ID: <288801.patch.7809138b7fe6@nixpkgs.nixlore.dev>
In-Reply-To: <288801@nixpkgs.nixlore.dev>
References: <288801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288801/commits/7809138b7fe6f6eeb3003683169f3c5209647709
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* move etcd tests to it's own directory
---
 nixos/tests/all-tests.nix         |   4 +-
 nixos/tests/etcd-cluster.nix      | 157 ------------------------------
 nixos/tests/etcd.nix              |  25 -----
 nixos/tests/etcd/etcd-cluster.nix | 157 ++++++++++++++++++++++++++++++
 nixos/tests/etcd/etcd.nix         |  25 +++++
 5 files changed, 184 insertions(+), 184 deletions(-)
 delete mode 100644 nixos/tests/etcd-cluster.nix
 delete mode 100644 nixos/tests/etcd.nix
 create mode 100644 nixos/tests/etcd/etcd-cluster.nix
 create mode 100644 nixos/tests/etcd/etcd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f713e3bfdc6f..2c08fdba6c98 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -290,8 +290,8 @@ in {
   activation-etc-overlay-mutable = runTest ./activation/etc-overlay-mutable.nix;
   activation-etc-overlay-immutable = runTest ./activation/etc-overlay-immutable.nix;
   activation-perlless = runTest ./activation/perlless.nix;
-  etcd = handleTestOn ["x86_64-linux"] ./etcd.nix {};
-  etcd-cluster = handleTestOn ["x86_64-linux"] ./etcd-cluster.nix {};
+  etcd = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./etcd/etcd.nix {};
+  etcd-cluster = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./etcd/etcd-cluster.nix {};
   etebase-server = handleTest ./etebase-server.nix {};
   etesync-dav = handleTest ./etesync-dav.nix {};
   evcc = handleTest ./evcc.nix {};
diff --git a/nixos/tests/etcd-cluster.nix b/nixos/tests/etcd-cluster.nix
deleted file mode 100644
index c77c0dd73c25..000000000000
--- a/nixos/tests/etcd-cluster.nix
+++ /dev/null
@@ -1,157 +0,0 @@
-# This test runs simple etcd cluster
-
-import ./make-test-python.nix ({ pkgs, ... } : let
-
-  runWithOpenSSL = file: cmd: pkgs.runCommand file {
-    buildInputs = [ pkgs.openssl ];
-  } cmd;
-
-  ca_key = runWithOpenSSL "ca-key.pem" "openssl genrsa -out $out 2048";
-  ca_pem = runWithOpenSSL "ca.pem" ''
-    openssl req \
-      -x509 -new -nodes -key ${ca_key} \
-      -days 10000 -out $out -subj "/CN=etcd-ca"
-  '';
-  etcd_key = runWithOpenSSL "etcd-key.pem" "openssl genrsa -out $out 2048";
-  etcd_csr = runWithOpenSSL "etcd.csr" ''
-    openssl req \
-       -new -key ${etcd_key} \
-       -out $out -subj "/CN=etcd" \
-       -config ${openssl_cnf}
-  '';
-  etcd_cert = runWithOpenSSL "etcd.pem" ''
-    openssl x509 \
-      -req -in ${etcd_csr} \
-      -CA ${ca_pem} -CAkey ${ca_key} \
-      -CAcreateserial -out $out \
-      -days 365 -extensions v3_req \
-      -extfile ${openssl_cnf}
-  '';
-
-  etcd_client_key = runWithOpenSSL "etcd-client-key.pem"
-    "openssl genrsa -out $out 2048";
-
-  etcd_client_csr = runWithOpenSSL "etcd-client-key.pem" ''
-    openssl req \
-      -new -key ${etcd_client_key} \
-      -out $out -subj "/CN=etcd-client" \
-      -config ${client_openssl_cnf}
-  '';
-
-  etcd_client_cert = runWithOpenSSL "etcd-client.crt" ''
-    openssl x509 \
-      -req -in ${etcd_client_csr} \
-      -CA ${ca_pem} -CAkey ${ca_key} -CAcreateserial \
-      -out $out -days 365 -extensions v3_req \
-      -extfile ${client_openssl_cnf}
-  '';
-
-  openssl_cnf = pkgs.writeText "openssl.cnf" ''
-    ions = v3_req
-    distinguished_name = req_distinguished_name
-    [req_distinguished_name]
-    [ v3_req ]
-    basicConstraints = CA:FALSE
-    keyUsage = digitalSignature, keyEncipherment
-    extendedKeyUsage = serverAuth, clientAuth
-    subjectAltName = @alt_names
-    [alt_names]
-    DNS.1 = node1
-    DNS.2 = node2
-    DNS.3 = node3
-    IP.1 = 127.0.0.1
-  '';
-
-  client_openssl_cnf = pkgs.writeText "client-openssl.cnf" ''
-    ions = v3_req
-    distinguished_name = req_distinguished_name
-    [req_distinguished_name]
-    [ v3_req ]
-    basicConstraints = CA:FALSE
-    keyUsage = digitalSignature, keyEncipherment
-    extendedKeyUsage = clientAuth
-  '';
-
-  nodeConfig = {
-    services = {
-      etcd = {
-        enable = true;
-        keyFile = etcd_key;
-        certFile = etcd_cert;
-        trustedCaFile = ca_pem;
-        clientCertAuth = true;
-        listenClientUrls = ["https://127.0.0.1:2379"];
-        listenPeerUrls = ["https://0.0.0.0:2380"];
-      };
-    };
-
-    environment.variables = {
-      ETCD_CERT_FILE = "${etcd_client_cert}";
-      ETCD_KEY_FILE = "${etcd_client_key}";
-      ETCD_CA_FILE = "${ca_pem}";
-      ETCDCTL_ENDPOINTS = "https://127.0.0.1:2379";
-      ETCDCTL_CACERT = "${ca_pem}";
-      ETCDCTL_CERT = "${etcd_cert}";
-      ETCDCTL_KEY = "${etcd_key}";
-    };
-
-    networking.firewall.allowedTCPPorts = [ 2380 ];
-  };
-in {
-  name = "etcd-cluster";
-
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ offline ];
-  };
-
-  nodes = {
-    node1 = { ... }: {
-      require = [nodeConfig];
-      services.etcd = {
-        initialCluster = ["node1=https://node1:2380" "node2=https://node2:2380"];
-        initialAdvertisePeerUrls = ["https://node1:2380"];
-      };
-    };
-
-    node2 = { ... }: {
-      require = [nodeConfig];
-      services.etcd = {
-        initialCluster = ["node1=https://node1:2380" "node2=https://node2:2380"];
-        initialAdvertisePeerUrls = ["https://node2:2380"];
-      };
-    };
-
-    node3 = { ... }: {
-      require = [nodeConfig];
-      services.etcd = {
-        initialCluster = ["node1=https://node1:2380" "node2=https://node2:2380" "node3=https://node3:2380"];
-        initialAdvertisePeerUrls = ["https://node3:2380"];
-        initialClusterState = "existing";
-      };
-    };
-  };
-
-  testScript = ''
-    with subtest("should start etcd cluster"):
-        node1.start()
-        node2.start()
-        node1.wait_for_unit("etcd.service")
-        node2.wait_for_unit("etcd.service")
-        node2.wait_until_succeeds("etcdctl endpoint status")
-        node1.succeed("etcdctl put /foo/bar 'Hello world'")
-        node2.succeed("etcdctl get /foo/bar | grep 'Hello world'")
-
-    with subtest("should add another member"):
-        node1.wait_until_succeeds("etcdctl member add node3 --peer-urls=https://node3:2380")
-        node3.start()
-        node3.wait_for_unit("etcd.service")
-        node3.wait_until_succeeds("etcdctl member list | grep 'node3'")
-        node3.succeed("etcdctl endpoint status")
-
-    with subtest("should survive member crash"):
-        node3.crash()
-        node1.succeed("etcdctl endpoint status")
-        node1.succeed("etcdctl put /foo/bar 'Hello degraded world'")
-        node1.succeed("etcdctl get /foo/bar | grep 'Hello degraded world'")
-  '';
-})
diff --git a/nixos/tests/etcd.nix b/nixos/tests/etcd.nix
deleted file mode 100644
index 79857778ae1b..000000000000
--- a/nixos/tests/etcd.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-# This test runs simple etcd node
-
-import ./make-test-python.nix ({ pkgs, ... } : {
-  name = "etcd";
-
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ offline ];
-  };
-
-  nodes = {
-    node = { ... }: {
-      services.etcd.enable = true;
-    };
-  };
-
-  testScript = ''
-    with subtest("should start etcd node"):
-        node.start()
-        node.wait_for_unit("etcd.service")
-
-    with subtest("should write and read some values to etcd"):
-        node.succeed("etcdctl put /foo/bar 'Hello world'")
-        node.succeed("etcdctl get /foo/bar | grep 'Hello world'")
-  '';
-})
diff --git a/nixos/tests/etcd/etcd-cluster.nix b/nixos/tests/etcd/etcd-cluster.nix
new file mode 100644
index 000000000000..734d56dbc223
--- /dev/null
+++ b/nixos/tests/etcd/etcd-cluster.nix
@@ -0,0 +1,157 @@
+# This test runs simple etcd cluster
+
+import ../make-test-python.nix ({ pkgs, ... } : let
+
+  runWithOpenSSL = file: cmd: pkgs.runCommand file {
+    buildInputs = [ pkgs.openssl ];
+  } cmd;
+
+  ca_key = runWithOpenSSL "ca-key.pem" "openssl genrsa -out $out 2048";
+  ca_pem = runWithOpenSSL "ca.pem" ''
+    openssl req \
+      -x509 -new -nodes -key ${ca_key} \
+      -days 10000 -out $out -subj "/CN=etcd-ca"
+  '';
+  etcd_key = runWithOpenSSL "etcd-key.pem" "openssl genrsa -out $out 2048";
+  etcd_csr = runWithOpenSSL "etcd.csr" ''
+    openssl req \
+       -new -key ${etcd_key} \
+       -out $out -subj "/CN=etcd" \
+       -config ${openssl_cnf}
+  '';
+  etcd_cert = runWithOpenSSL "etcd.pem" ''
+    openssl x509 \
+      -req -in ${etcd_csr} \
+      -CA ${ca_pem} -CAkey ${ca_key} \
+      -CAcreateserial -out $out \
+      -days 365 -extensions v3_req \
+      -extfile ${openssl_cnf}
+  '';
+
+  etcd_client_key = runWithOpenSSL "etcd-client-key.pem"
+    "openssl genrsa -out $out 2048";
+
+  etcd_client_csr = runWithOpenSSL "etcd-client-key.pem" ''
+    openssl req \
+      -new -key ${etcd_client_key} \
+      -out $out -subj "/CN=etcd-client" \
+      -config ${client_openssl_cnf}
+  '';
+
+  etcd_client_cert = runWithOpenSSL "etcd-client.crt" ''
+    openssl x509 \
+      -req -in ${etcd_client_csr} \
+      -CA ${ca_pem} -CAkey ${ca_key} -CAcreateserial \
+      -out $out -days 365 -extensions v3_req \
+      -extfile ${client_openssl_cnf}
+  '';
+
+  openssl_cnf = pkgs.writeText "openssl.cnf" ''
+    ions = v3_req
+    distinguished_name = req_distinguished_name
+    [req_distinguished_name]
+    [ v3_req ]
+    basicConstraints = CA:FALSE
+    keyUsage = digitalSignature, keyEncipherment
+    extendedKeyUsage = serverAuth, clientAuth
+    subjectAltName = @alt_names
+    [alt_names]
+    DNS.1 = node1
+    DNS.2 = node2
+    DNS.3 = node3
+    IP.1 = 127.0.0.1
+  '';
+
+  client_openssl_cnf = pkgs.writeText "client-openssl.cnf" ''
+    ions = v3_req
+    distinguished_name = req_distinguished_name
+    [req_distinguished_name]
+    [ v3_req ]
+    basicConstraints = CA:FALSE
+    keyUsage = digitalSignature, keyEncipherment
+    extendedKeyUsage = clientAuth
+  '';
+
+  nodeConfig = {
+    services = {
+      etcd = {
+        enable = true;
+        keyFile = etcd_key;
+        certFile = etcd_cert;
+        trustedCaFile = ca_pem;
+        clientCertAuth = true;
+        listenClientUrls = ["https://127.0.0.1:2379"];
+        listenPeerUrls = ["https://0.0.0.0:2380"];
+      };
+    };
+
+    environment.variables = {
+      ETCD_CERT_FILE = "${etcd_client_cert}";
+      ETCD_KEY_FILE = "${etcd_client_key}";
+      ETCD_CA_FILE = "${ca_pem}";
+      ETCDCTL_ENDPOINTS = "https://127.0.0.1:2379";
+      ETCDCTL_CACERT = "${ca_pem}";
+      ETCDCTL_CERT = "${etcd_cert}";
+      ETCDCTL_KEY = "${etcd_key}";
+    };
+
+    networking.firewall.allowedTCPPorts = [ 2380 ];
+  };
+in {
+  name = "etcd-cluster";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ offline ];
+  };
+
+  nodes = {
+    node1 = { ... }: {
+      require = [nodeConfig];
+      services.etcd = {
+        initialCluster = ["node1=https://node1:2380" "node2=https://node2:2380"];
+        initialAdvertisePeerUrls = ["https://node1:2380"];
+      };
+    };
+
+    node2 = { ... }: {
+      require = [nodeConfig];
+      services.etcd = {
+        initialCluster = ["node1=https://node1:2380" "node2=https://node2:2380"];
+        initialAdvertisePeerUrls = ["https://node2:2380"];
+      };
+    };
+
+    node3 = { ... }: {
+      require = [nodeConfig];
+      services.etcd = {
+        initialCluster = ["node1=https://node1:2380" "node2=https://node2:2380" "node3=https://node3:2380"];
+        initialAdvertisePeerUrls = ["https://node3:2380"];
+        initialClusterState = "existing";
+      };
+    };
+  };
+
+  testScript = ''
+    with subtest("should start etcd cluster"):
+        node1.start()
+        node2.start()
+        node1.wait_for_unit("etcd.service")
+        node2.wait_for_unit("etcd.service")
+        node2.wait_until_succeeds("etcdctl endpoint status")
+        node1.succeed("etcdctl put /foo/bar 'Hello world'")
+        node2.succeed("etcdctl get /foo/bar | grep 'Hello world'")
+
+    with subtest("should add another member"):
+        node1.wait_until_succeeds("etcdctl member add node3 --peer-urls=https://node3:2380")
+        node3.start()
+        node3.wait_for_unit("etcd.service")
+        node3.wait_until_succeeds("etcdctl member list | grep 'node3'")
+        node3.succeed("etcdctl endpoint status")
+
+    with subtest("should survive member crash"):
+        node3.crash()
+        node1.succeed("etcdctl endpoint status")
+        node1.succeed("etcdctl put /foo/bar 'Hello degraded world'")
+        node1.succeed("etcdctl get /foo/bar | grep 'Hello degraded world'")
+  '';
+})
diff --git a/nixos/tests/etcd/etcd.nix b/nixos/tests/etcd/etcd.nix
new file mode 100644
index 000000000000..a32d0f9a55d1
--- /dev/null
+++ b/nixos/tests/etcd/etcd.nix
@@ -0,0 +1,25 @@
+# This test runs simple etcd node
+
+import ../make-test-python.nix ({ pkgs, ... } : {
+  name = "etcd";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ offline ];
+  };
+
+  nodes = {
+    node = { ... }: {
+      services.etcd.enable = true;
+    };
+  };
+
+  testScript = ''
+    with subtest("should start etcd node"):
+        node.start()
+        node.wait_for_unit("etcd.service")
+
+    with subtest("should write and read some values to etcd"):
+        node.succeed("etcdctl put /foo/bar 'Hello world'")
+        node.succeed("etcdctl get /foo/bar | grep 'Hello world'")
+  '';
+})
