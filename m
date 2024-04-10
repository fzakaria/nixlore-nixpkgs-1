From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icecast: add nixosTest
Date: Wed, 10 Apr 2024 05:45:45 +0000
Message-ID: <303027.patch.a41f21b9411a@nixpkgs.nixlore.dev>
In-Reply-To: <303027@nixpkgs.nixlore.dev>
References: <303027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303027/commits/a41f21b9411a69816207398c692b4635b117a696
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/web-apps/icecast.nix | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 nixos/tests/web-apps/icecast.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6f78d68730c9..1ff1f1939049 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -393,6 +393,7 @@ in {
   herbstluftwm = handleTest ./herbstluftwm.nix {};
   homepage-dashboard = handleTest ./homepage-dashboard.nix {};
   honk = runTest ./honk.nix;
+  icecast = handleTest ./web-apps/icecast.nix {};
   installed-tests = pkgs.recurseIntoAttrs (handleTest ./installed-tests {});
   invidious = handleTest ./invidious.nix {};
   livebook-service = handleTest ./livebook-service.nix {};
diff --git a/nixos/tests/web-apps/icecast.nix b/nixos/tests/web-apps/icecast.nix
new file mode 100644
index 000000000000..fb688e6eee03
--- /dev/null
+++ b/nixos/tests/web-apps/icecast.nix
@@ -0,0 +1,25 @@
+import ../make-test-python.nix ({ lib, pkgs, ... }: {
+  name = "icecast";
+
+  meta = with lib.maintainers; {
+    maintainers = [ ];
+  };
+
+  nodes.machine = { ... }: {
+    services.icecast = {
+      enable = true;
+      admin.password = "test";
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("icecast.service")
+    #machine.wait_until_succeeds("journalctl --since -1m --unit icecast --grep TODO")
+
+    with subtest("Home screen loads"):
+        machine.succeed(
+            "curl -sSfL http://[::]:8000"
+        )
+  '';
+})
