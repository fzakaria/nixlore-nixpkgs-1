From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Add tests for firefly-iii-data-importer nixos module
Date: Thu, 01 Aug 2024 13:10:27 +0000
Message-ID: <331524.patch.baec8545051f@nixpkgs.nixlore.dev>
In-Reply-To: <331524@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524/commits/baec8545051f0af7727be74e05c477b0d9d30776
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 nixos/tests/all-tests.nix                 |  1 +
 nixos/tests/firefly-iii-data-importer.nix | 24 +++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/tests/firefly-iii-data-importer.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f52b731ec228..10026ef2c3ae 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -324,6 +324,7 @@ in {
   filesender = handleTest ./filesender.nix {};
   filesystems-overlayfs = runTest ./filesystems-overlayfs.nix;
   firefly-iii = handleTest ./firefly-iii.nix {};
+  firefly-iii-data-importer = handleTest ./firefly-iii-data-importer.nix {};
   firefox = handleTest ./firefox.nix { firefoxPackage = pkgs.firefox; };
   firefox-beta = handleTest ./firefox.nix { firefoxPackage = pkgs.firefox-beta; };
   firefox-devedition = handleTest ./firefox.nix { firefoxPackage = pkgs.firefox-devedition; };
diff --git a/nixos/tests/firefly-iii-data-importer.nix b/nixos/tests/firefly-iii-data-importer.nix
new file mode 100644
index 000000000000..a7fb27dc2c46
--- /dev/null
+++ b/nixos/tests/firefly-iii-data-importer.nix
@@ -0,0 +1,24 @@
+import ./make-test-python.nix ({ pkgs, ...} :
+
+{
+  name = "firefly-iii-data-importer";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ litchipi ];
+  };
+
+  nodes = {
+    server = {
+      services.firefly-iii.data-importer = {
+        enable = true;
+        port = 9001;
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    server.wait_for_unit("firefly-iii-data-importer.service")
+    server.wait_for_open_port(9001)
+    server.succeed("curl --fail http://localhost:9001")
+  '';
+})
