From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.hysteria: init
Date: Mon, 29 Apr 2024 02:04:01 +0000
Message-ID: <307601.patch.8311456a06ea@nixpkgs.nixlore.dev>
In-Reply-To: <307601@nixpkgs.nixlore.dev>
References: <307601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307601/commits/8311456a06ea93d5ef6bf3bb288138df106fbb9c
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/hysteria.nix             | 92 ++++++++++++++++++++++++++++
 pkgs/by-name/hy/hysteria/package.nix |  6 +-
 3 files changed, 98 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/hysteria.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 343500f195e2..bcf9fea7d593 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -753,6 +753,7 @@ in
   hound = runTest ./hound.nix;
   hub = runTest ./git/hub.nix;
   hydra = runTest ./hydra;
+  hysteria = runTest ./hysteria.nix;
   i18n = runTest ./i18n.nix;
   i3wm = runTest ./i3wm.nix;
   icecast = runTest ./icecast.nix;
diff --git a/nixos/tests/hysteria.nix b/nixos/tests/hysteria.nix
new file mode 100644
index 000000000000..95a3088115af
--- /dev/null
+++ b/nixos/tests/hysteria.nix
@@ -0,0 +1,92 @@
+{ lib, pkgs, ... }:
+{
+  name = "hysteria";
+  meta.maintainers = with pkgs.lib.maintainers; [ Guanran928 ];
+
+  nodes.client = {
+    networking = {
+      useDHCP = false;
+      interfaces.eth1.ipv4.addresses = lib.singleton {
+        address = "10.0.0.1";
+        prefixLength = 24;
+      };
+    };
+
+    services.hysteria = {
+      enable = true;
+      mode = "client";
+      settings = {
+        server = "10.0.0.2";
+        auth = "hunter2";
+        http.listen = "127.0.0.1:8080";
+        tls.insecure = true;
+      };
+    };
+  };
+
+  nodes.server = {
+    networking = {
+      useDHCP = false;
+      firewall.allowedUDPPorts = [ 443 ];
+      interfaces.eth1.ipv4.addresses = lib.singleton {
+        address = "10.0.0.2";
+        prefixLength = 24;
+      };
+    };
+
+    services.hysteria = {
+      enable = true;
+      mode = "server";
+      settings = {
+        tls = {
+          cert = ./common/acme/server/acme.test.cert.pem;
+          key = ./common/acme/server/acme.test.key.pem;
+          sniGuard = "disable";
+        };
+
+        auth = {
+          type = "password";
+          password = "hunter2";
+        };
+
+        masquerade = {
+          type = "proxy";
+          proxy = {
+            url = "https://news.ycombinator.com/";
+            rewriteHost = true;
+          };
+        };
+      };
+    };
+  };
+
+  nodes.target = {
+    networking = {
+      useDHCP = false;
+      firewall.allowedTCPPorts = [ 80 ];
+      interfaces.eth1.ipv4.addresses = lib.singleton {
+        address = "10.0.0.3";
+        prefixLength = 24;
+      };
+    };
+
+    services.nginx = {
+      enable = true;
+      statusPage = true;
+    };
+  };
+
+  testScript = /* python */ ''
+    # Wait until it starts
+    target.wait_for_unit("nginx.service")
+    target.wait_for_open_port(80)
+
+    server.wait_for_unit("hysteria.service")
+
+    client.wait_for_unit("hysteria.service")
+    client.wait_for_open_port(8080)
+
+    # Proxy
+    client.succeed("curl --fail --max-time 10 --proxy http://localhost:8080 http://10.0.0.3:80")
+  '';
+}
diff --git a/pkgs/by-name/hy/hysteria/package.nix b/pkgs/by-name/hy/hysteria/package.nix
index 058e7623946b..45eb46927e7d 100644
--- a/pkgs/by-name/hy/hysteria/package.nix
+++ b/pkgs/by-name/hy/hysteria/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   makeBinaryWrapper,
   nix-update-script,
+  nixosTests,
 }:
 buildGoModule (finalAttrs: {
   pname = "hysteria";
@@ -42,7 +43,10 @@ buildGoModule (finalAttrs: {
   # Network required
   doCheck = false;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) hysteria; };
+  };
 
   meta = {
     description = "Feature-packed proxy & relay utility optimized for lossy, unstable connections";
