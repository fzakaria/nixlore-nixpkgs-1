From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nixos/tests/authentik: init tests
Date: Wed, 02 Oct 2024 14:38:43 +0000
Message-ID: <345940.patch.deff7f841d91@nixpkgs.nixlore.dev>
In-Reply-To: <345940@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940/commits/deff7f841d913a2e5fc52ace39761741be6edaf0
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/web-apps/authentik.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/tests/web-apps/authentik.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af9d79f649bd..40361862bcca 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -140,6 +140,7 @@ in {
   audiobookshelf = handleTest ./audiobookshelf.nix {};
   auth-mysql = handleTest ./auth-mysql.nix {};
   authelia = handleTest ./authelia.nix {};
+  authentik = handleTest ./web-apps/authentik.nix {};
   avahi = handleTest ./avahi.nix {};
   avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
   ayatana-indicators = runTest ./ayatana-indicators.nix;
diff --git a/nixos/tests/web-apps/authentik.nix b/nixos/tests/web-apps/authentik.nix
new file mode 100644
index 000000000000..f3c49a3c101a
--- /dev/null
+++ b/nixos/tests/web-apps/authentik.nix
@@ -0,0 +1,27 @@
+import ../make-test-python.nix (
+  { ... }:
+  {
+    name = "authentik-nixos";
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = with pkgs; [ openssl ];
+
+        services.authentik = {
+          enable = true;
+          secretsFile = "/run/secrets/authentik";
+          environment.AUTHENTIK_LOG_LEVEL = "debug";
+        };
+      };
+
+    testScript = ''
+      machine.succeed("mkdir -p /run/secrets ; echo \"AUTHENTIK_SECRET_KEY=$(openssl rand -base64 60 | tr -d '\n')\" > /run/secrets/authentik ; echo \"AUTHENTIK_BOOTSTRAP_PASSWORD=admin\" >> /run/secrets/authentik")
+
+      machine.wait_for_unit("authentik-server.service")
+
+      machine.wait_for_open_port(9000)
+      machine.wait_until_succeeds("curl --fail http://localhost:9000/api/v3/root/config", 100)
+    '';
+  }
+)
