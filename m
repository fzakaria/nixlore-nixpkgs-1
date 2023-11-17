From: "Jonathan Zielinski" <jozi@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/opensearch-dashboards: init
Date: Fri, 17 Nov 2023 08:45:01 +0000
Message-ID: <268062.patch.6ae93aa70d2c@nixpkgs.nixlore.dev>
In-Reply-To: <268062@nixpkgs.nixlore.dev>
References: <268062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268062/commits/6ae93aa70d2c09ebea7461b2b73e1b73a9f05af1
X-GitHub-Login: 0z13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/opensearch-dashboards.nix         | 28 +++++++++++++++++++
 .../op/opensearch-dashboards/package.nix      |  4 +++
 3 files changed, 33 insertions(+)
 create mode 100644 nixos/tests/opensearch-dashboards.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6c127efa4cea..05e914996491 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -607,6 +607,7 @@ in {
   openarena = handleTest ./openarena.nix {};
   openldap = handleTest ./openldap.nix {};
   opensearch = discoverTests (import ./opensearch.nix);
+  opensearch-dashboards = discoverTests (import ./opensearch-dashboards.nix);
   openresty-lua = handleTest ./openresty-lua.nix {};
   opensmtpd = handleTest ./opensmtpd.nix {};
   opensmtpd-rspamd = handleTest ./opensmtpd-rspamd.nix {};
diff --git a/nixos/tests/opensearch-dashboards.nix b/nixos/tests/opensearch-dashboards.nix
new file mode 100644
index 000000000000..775f6d431c85
--- /dev/null
+++ b/nixos/tests/opensearch-dashboards.nix
@@ -0,0 +1,28 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+{
+
+  name = "opensearch-dashboards";
+
+  nodes = {
+    dashboards = {
+      # Enough memory For JVM.
+      virtualisation.memorySize = 2048;
+      services.opensearch.enable = true;
+      services.opensearch-dashboards.enable = true;
+      services.opensearch-dashboards.settings = {
+        opensearch = {
+          username = "admin";
+          password = "admin";
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("opensearch-dashboards.service")
+    machine.wait_for_open_port(9200)
+    machine.succeed("curl -f http://admin:admin@localhost:9200")
+  '';
+})
+
diff --git a/pkgs/by-name/op/opensearch-dashboards/package.nix b/pkgs/by-name/op/opensearch-dashboards/package.nix
index a87f378b3b60..df822a535a17 100644
--- a/pkgs/by-name/op/opensearch-dashboards/package.nix
+++ b/pkgs/by-name/op/opensearch-dashboards/package.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , makeWrapper
+, nixosTests
 , fetchurl
 , nodejs
 , coreutils
@@ -32,5 +33,8 @@ stdenv.mkDerivation rec {
     homepage = "https://opensearch.org/docs/latest/dashboards/index/";
     maintainers = with lib.maintainers; [ _0z13 ];
   };
+
+  passthru.tests = nixosTests.opensearch-dashboards;
+
 }
 
