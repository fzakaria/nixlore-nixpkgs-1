From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] added a basic test
Date: Thu, 21 Mar 2024 04:53:03 +0000
Message-ID: <297619.patch.1af4d4794b8d@nixpkgs.nixlore.dev>
In-Reply-To: <297619@nixpkgs.nixlore.dev>
References: <297619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297619/commits/1af4d4794b8d00be20c66391c354925881673850
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/linkwarden.nix | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 nixos/tests/linkwarden.nix

diff --git a/nixos/tests/linkwarden.nix b/nixos/tests/linkwarden.nix
new file mode 100644
index 000000000000..70b15cfb7bbc
--- /dev/null
+++ b/nixos/tests/linkwarden.nix
@@ -0,0 +1,35 @@
+import ./make-test-python.nix (
+  { pkgs, ... }:
+  {
+    name = "linkwarden";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ ericthemagician ];
+    };
+
+    nodes.machine =
+      { ... }:
+      {
+        imports = [ ../modules/profiles/minimal.nix ];
+        services.linkwarden = {
+          enable = true;
+          nginx = { };
+          secret = "secret";
+          domain = "linkwarden.nix";
+        };
+        networking.extraHosts = ''
+          127.0.0.1 linkwarden.nix
+        '';
+      };
+
+    testScript = ''
+      start_all()
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_unit("linkwarden.service")
+      # wait for the service to really start
+      machine.sleep(10)
+      machine.succeed("curl -s http://localhost:3000")
+      machine.succeed("curl -s http://linkwarden.nix")
+      machine.shutdown()
+    '';
+  }
+)
