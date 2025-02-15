From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgweb: add NixOS test
Date: Sat, 15 Feb 2025 09:17:34 +0000
Message-ID: <382268.patch.2fd6e913b2d7@nixpkgs.nixlore.dev>
In-Reply-To: <382268@nixpkgs.nixlore.dev>
References: <382268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382268/commits/2fd6e913b2d72ab94223d051c7b87234407b8fef
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain this package and I'd llike to be able to merge minor version
bumps without having to manually test the package.

refs https://github.com/Thaigersprint/thaigersprint-2025/issues/1
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/pgweb.nix     | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 nixos/tests/pgweb.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3e29907f3c5a..c84fd7cc84ed 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -822,6 +822,7 @@ in {
   pgadmin4 = handleTest ./pgadmin4.nix {};
   pgbouncer = handleTest ./pgbouncer.nix {};
   pghero = runTest ./pghero.nix;
+  pgweb = runTest ./pgweb.nix;
   pgmanage = handleTest ./pgmanage.nix {};
   phosh = handleTest ./phosh.nix {};
   photonvision = handleTest ./photonvision.nix {};
diff --git a/nixos/tests/pgweb.nix b/nixos/tests/pgweb.nix
new file mode 100644
index 000000000000..3939ae958d70
--- /dev/null
+++ b/nixos/tests/pgweb.nix
@@ -0,0 +1,32 @@
+{ lib, ... }:
+{
+  name = "pgweb";
+  meta.maintainers = [ lib.maintainers.zupo ];
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      services.postgresql = {
+        enable = true;
+        authentication = ''
+          host    all   all   ::1/128        trust
+        '';
+      };
+      environment.systemPackages = [ pkgs.pgweb ];
+
+      systemd.services.myservice = {
+        serviceConfig = {
+          ExecStart = "${pkgs.pgweb}/bin/pgweb --url postgresql://postgres@localhost:5432/postgres";
+        };
+        path = [ pkgs.getent ];
+        after = [ "postgresql.service" ];
+        wantedBy = [ "multi-user.target" ];
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("myservice.service")
+    machine.wait_for_open_port(8081)
+    machine.wait_until_succeeds("curl -sSf localhost:8081 | grep '<div class=\"title\">Table Information</div>'")
+  '';
+}
