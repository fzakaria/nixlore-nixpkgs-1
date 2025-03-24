From: "Izel Nakri" <contact@izelnakri.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests/bitbox-bridge: init
Date: Mon, 24 Mar 2025 18:50:39 +0000
Message-ID: <392817.patch.2da806bb5025@nixpkgs.nixlore.dev>
In-Reply-To: <392817@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817/commits/2da806bb5025d150d4f302b179175214e15d509a
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only run these tests on linux
Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/tests/all-tests.nix     |  1 +
 nixos/tests/bitbox-bridge.nix | 30 ++++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/tests/bitbox-bridge.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 27124bb953d7..62ec49f4281b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -214,6 +214,7 @@ in {
   bind = handleTest ./bind.nix {};
   bird = handleTest ./bird.nix {};
   birdwatcher = handleTest ./birdwatcher.nix {};
+  bitbox-bridge = runTest ./bitbox-bridge.nix;
   bitcoind = handleTest ./bitcoind.nix {};
   bittorrent = handleTest ./bittorrent.nix {};
   blockbook-frontend = handleTest ./blockbook-frontend.nix {};
diff --git a/nixos/tests/bitbox-bridge.nix b/nixos/tests/bitbox-bridge.nix
new file mode 100644
index 000000000000..0fe4ea94acb9
--- /dev/null
+++ b/nixos/tests/bitbox-bridge.nix
@@ -0,0 +1,30 @@
+{ lib, ... }:
+
+let
+  testPort = 8179;
+in
+{
+  name = "bitbox-bridge";
+  meta = {
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      izelnakri
+      tensor5
+    ];
+  };
+
+  nodes.machine = {
+    services.bitbox-bridge = {
+      enable = true;
+      port = testPort;
+      runOnMount = false;
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("bitbox-bridge.service")
+    machine.wait_for_open_port(${toString testPort})
+    machine.wait_until_succeeds("curl -fL http://localhost:${toString testPort}/api/info | grep version")
+  '';
+}
