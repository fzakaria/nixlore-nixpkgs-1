From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: add graphics to check if gbm is there
Date: Thu, 26 Dec 2024 19:10:27 +0000
Message-ID: <368393.patch.1e7c52f42a02@nixpkgs.nixlore.dev>
In-Reply-To: <368393@nixpkgs.nixlore.dev>
References: <368393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368393/commits/1e7c52f42a029f2ccfd5111e4e92cdcbb6fe6273
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/graphics.nix  | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 nixos/tests/graphics.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e932f8ab686d..b62af1cb0c1e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -410,6 +410,7 @@ in {
   gotosocial = runTest ./web-apps/gotosocial.nix;
   grafana = handleTest ./grafana {};
   grafana-agent = handleTest ./grafana-agent.nix {};
+  graphics = handleTest ./graphics.nix {};
   graphite = handleTest ./graphite.nix {};
   graylog = handleTest ./graylog.nix {};
   greetd-no-shadow = handleTest ./greetd-no-shadow.nix {};
diff --git a/nixos/tests/graphics.nix b/nixos/tests/graphics.nix
new file mode 100644
index 000000000000..f7ca4740bead
--- /dev/null
+++ b/nixos/tests/graphics.nix
@@ -0,0 +1,22 @@
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+  {
+    name = "graphics-gbm";
+    meta = {
+      maintainers = [ lib.maintainers.lucasew ];
+    };
+    nodes = {
+      battlestation =
+        { config, ... }:
+        {
+          hardware.graphics.enable = true;
+        };
+    };
+
+    testScript = ''
+      start_all()
+      battlestation.wait_for_unit('multi-user.target')
+      battlestation.succeed('[ -e /run/opengl-driver/lib/gbm/dri_gbm.so ]')
+    '';
+  }
+)
