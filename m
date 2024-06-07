From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/sozu: Added test
Date: Fri, 07 Jun 2024 17:32:57 +0000
Message-ID: <318057.patch.3ac675326a48@nixpkgs.nixlore.dev>
In-Reply-To: <318057@nixpkgs.nixlore.dev>
References: <318057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318057/commits/3ac675326a484c14e1ffb1f8410a3798d12dfbf8
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/web-servers/sozu.nix | 92 ++++++++++++++++++++++++++++++++
 2 files changed, 93 insertions(+)
 create mode 100644 nixos/tests/web-servers/sozu.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ddeeeb298c35..36df2cb253f1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -853,6 +853,7 @@ in {
   soft-serve = handleTest ./soft-serve.nix {};
   sogo = handleTest ./sogo.nix {};
   soju = handleTest ./soju.nix {};
+  sozu = handleTest ./web-servers/sozu.nix {};
   solanum = handleTest ./solanum.nix {};
   sonarr = handleTest ./sonarr.nix {};
   sonic-server = handleTest ./sonic-server.nix {};
diff --git a/nixos/tests/web-servers/sozu.nix b/nixos/tests/web-servers/sozu.nix
new file mode 100644
index 000000000000..3fc1033ee5bf
--- /dev/null
+++ b/nixos/tests/web-servers/sozu.nix
@@ -0,0 +1,92 @@
+import ../make-test-python.nix ({ lib, pkgs, ... }:
+
+{
+  name = "sozu";
+  meta.maintainers = with pkgs.lib.maintainers; [ Br1ght0ne gaelreyrol ];
+
+  nodes = {
+    backend = { config, pkgs, ... }: {
+      networking.firewall.allowedTCPPorts = [ 8080 ];
+
+      networking.interfaces.eth1.ipv6.addresses = lib.mkForce [
+        { address = "fd21::1"; prefixLength = 64; }
+      ];
+
+      services.static-web-server = {
+        enable = true;
+        listen = "[::]:8080";
+        root = toString (pkgs.writeTextDir "nixos-test.html" ''
+          <h1>Hello NixOS!</h1>
+        '');
+        configuration = {
+          general = { directory-listing = true; };
+        };
+      };
+    };
+
+    sozu = { config, pkgs, ... }: {
+      networking.firewall.allowedTCPPorts = [ 80 ];
+
+      networking.interfaces.eth1.ipv6.addresses = lib.mkForce [
+        { address = "fd21::2"; prefixLength = 64; }
+      ];
+
+      services.sozu = {
+        enable = true;
+        settings = {
+          clusters = {
+            "TestCluster" = {
+              protocol = "http";
+
+              frontends = [
+                {
+                  address = "[::]:80";
+                  hostname = "sozu";
+                }
+              ];
+
+              backends = [
+                { address = "[fd21::1]:8080"; }
+              ];
+            };
+           };
+          listeners = [
+            {
+              protocol = "http";
+              address = "[::]:80";
+            }
+          ];
+        };
+      };
+    };
+
+    client = { config, pkgs, ... }: { };
+  };
+
+  testScript =
+  ''
+    backend.wait_for_unit("static-web-server.socket")
+    backend.wait_for_open_port(8080)
+
+    sozu.wait_for_unit("sozu")
+    sozu.wait_for_open_port(80)
+    sozu.wait_for_file("/run/sozu/sozu.pid")
+
+    sozu.wait_until_succeeds(
+      "journalctl -o cat -u sozu.service | grep 'Successfully loaded the config'"
+    )
+
+    response = client.wait_until_succeeds(
+      "curl -sSf http://sozu/nixos-test.html"
+    )
+    assert "Hello NixOS!" in response
+
+    sozu.wait_until_succeeds(
+      "journalctl -o cat -u sozu.service | grep 'HTTP sozu GET /nixos-test.html 200'"
+    )
+
+    sozu.log(sozu.succeed(
+      "systemd-analyze security sozu.service | grep -v '✓'"
+    ))
+  '';
+})
