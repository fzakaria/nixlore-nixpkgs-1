From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.pcscd: init
Date: Sun, 08 Sep 2024 18:25:24 +0000
Message-ID: <340570.patch.e36f88f9cb38@nixpkgs.nixlore.dev>
In-Reply-To: <340570@nixpkgs.nixlore.dev>
References: <340570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340570/commits/e36f88f9cb38b15803ad537caacd630069afba26
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/pcscd.nix     | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/tests/pcscd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76867b74b49d..061119a2bf0b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1131,6 +1131,7 @@ in
   paperless = runTest ./paperless.nix;
   parsedmarc = handleTest ./parsedmarc { };
   password-option-override-ordering = runTest ./password-option-override-ordering.nix;
+  pcscd = runTest ./pcscd.nix;
   pdns-recursor = runTest ./pdns-recursor.nix;
   pds = runTest ./pds.nix;
   peerflix = runTest ./peerflix.nix;
diff --git a/nixos/tests/pcscd.nix b/nixos/tests/pcscd.nix
new file mode 100644
index 000000000000..1e026bbbd356
--- /dev/null
+++ b/nixos/tests/pcscd.nix
@@ -0,0 +1,24 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+  {
+    name = "pcscd";
+    meta.maintainers = [ lib.maintainers.anthonyroussel ];
+
+    nodes = {
+      pcscd =
+        { ... }:
+        {
+          services.pcscd.enable = true;
+          security.polkit.enable = true;
+        };
+    };
+
+    testScript = ''
+      start_all()
+
+      pcscd.succeed("systemctl start pcscd")
+      pcscd.wait_for_unit("pcscd.service")
+      pcscd.wait_for_file("/run/pcscd/pcscd.pid")
+    '';
+  }
+)
