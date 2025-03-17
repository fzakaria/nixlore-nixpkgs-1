From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.snips-sh: init
Date: Mon, 17 Mar 2025 12:19:04 +0000
Message-ID: <390655.patch.98460649ab80@nixpkgs.nixlore.dev>
In-Reply-To: <390655@nixpkgs.nixlore.dev>
References: <390655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390655/commits/98460649ab80823a0bbe289b40e06403041817f4
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: NotAShelf <raf@notashelf.dev>
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/snips-sh.nix  | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/tests/snips-sh.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 34af2e0f2202..3a0f0db4c506 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1335,6 +1335,7 @@ in
   snapcast = runTest ./snapcast.nix;
   snapper = runTest ./snapper.nix;
   snipe-it = runTest ./web-apps/snipe-it.nix;
+  snips-sh = runTest ./snips-sh.nix;
   soapui = runTest ./soapui.nix;
   soft-serve = runTest ./soft-serve.nix;
   sogo = runTest ./sogo.nix;
diff --git a/nixos/tests/snips-sh.nix b/nixos/tests/snips-sh.nix
new file mode 100644
index 000000000000..04e40472e412
--- /dev/null
+++ b/nixos/tests/snips-sh.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+{
+  name = "snips-sh";
+
+  nodes.machine = {
+    services.snips-sh = {
+      enable = true;
+      settings = {
+        SNIPS_HTTP_INTERNAL = "http://0.0.0.0:8080";
+        SNIPS_SSH_INTERNAL = "ssh://0.0.0.0:2222";
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("snips-sh.service")
+    machine.wait_for_open_port(8080)
+    machine.succeed("curl --fail http://localhost:8080")
+  '';
+
+  meta.maintainers = with lib.maintainers; [
+    isabelroses
+    NotAShelf
+  ];
+}
