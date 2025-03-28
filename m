From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] colord: wip nixos test
Date: Fri, 28 Mar 2025 23:43:32 +0000
Message-ID: <394141.patch.64ce77b36b2b@nixpkgs.nixlore.dev>
In-Reply-To: <394141@nixpkgs.nixlore.dev>
References: <394141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394141/commits/64ce77b36b2b9762eedc34d55d0f178f938079ac
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/colord.nix    | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 nixos/tests/colord.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c746802f5e57..68639675dbd1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -275,6 +275,7 @@ in {
   cockroachdb = handleTestOn ["x86_64-linux"] ./cockroachdb.nix {};
   code-server = handleTest ./code-server.nix {};
   coder = handleTest ./coder.nix {};
+  colord = runTest ./colord.nix;
   collectd = handleTest ./collectd.nix {};
   commafeed = handleTest ./commafeed.nix {};
   conduwuit = runTest ./matrix/conduwuit.nix;
diff --git a/nixos/tests/colord.nix b/nixos/tests/colord.nix
new file mode 100644
index 000000000000..148871b12b51
--- /dev/null
+++ b/nixos/tests/colord.nix
@@ -0,0 +1,12 @@
+{ ...}: {
+  name = "colord";
+  nodes.machine = {
+    services.colord.enable = true;
+  };
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    
+    with subtest("colord daemon started"):
+          machine.succeed("systemctl status colord.service")
+  '';
+}
