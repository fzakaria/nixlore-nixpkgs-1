From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests: add wakapi
Date: Tue, 22 Oct 2024 09:28:41 +0000
Message-ID: <350435.patch.05d349dd293b@nixpkgs.nixlore.dev>
In-Reply-To: <350435@nixpkgs.nixlore.dev>
References: <350435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350435/commits/05d349dd293b1f15c14e5e4ceaa75c559670e9da
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/wakapi.nix    | 40 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 nixos/tests/wakapi.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0934c25ff9d6..fb85df8808f1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1108,6 +1108,7 @@ in {
   vscode-remote-ssh = handleTestOn ["x86_64-linux"] ./vscode-remote-ssh.nix {};
   vscodium = discoverTests (import ./vscodium.nix);
   vsftpd = handleTest ./vsftpd.nix {};
+  wakapi = handleTest ./wakapi.nix {};
   warzone2100 = handleTest ./warzone2100.nix {};
   wasabibackend = handleTest ./wasabibackend.nix {};
   wastebin = handleTest ./wastebin.nix {};
diff --git a/nixos/tests/wakapi.nix b/nixos/tests/wakapi.nix
new file mode 100644
index 000000000000..2e611a986e30
--- /dev/null
+++ b/nixos/tests/wakapi.nix
@@ -0,0 +1,40 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+  {
+    name = "Wakapi";
+
+    nodes.machine = {
+      services.wakapi = {
+        enable = true;
+        settings = {
+          server.port = 3000; # upstream default, set explicitly in case upstream changes it
+
+          db = {
+            dialect = "postgres"; # `createLocally` only supports postgres
+            host = "/run/postgresql";
+            port = 5432; # service will fail if port is not set
+            name = "wakapi";
+            user = "wakapi";
+          };
+        };
+
+        database.createLocally = true;
+
+        # Created with `cat /dev/urandom | LC_ALL=C tr -dc 'a-zA-Z0-9' | fold -w ${1:-32} | head -n 1`
+        # Prefer passwordSaltFile in production.
+        passwordSalt = "NpqCY7eY7fMoIWYmPx5mAgr6YoSlXSuI";
+      };
+    };
+
+    # Test that the service is running and that it is reachable.
+    # This is not very comprehensive for a test, but it should
+    # catch very basic mistakes in the module.
+    testScript = ''
+      machine.wait_for_unit("wakapi.service")
+      machine.wait_for_open_port(3000)
+      machine.succeed("curl --fail http://localhost:3000")
+    '';
+
+    meta.maintainers = [ lib.maintainers.NotAShelf ];
+  }
+)
