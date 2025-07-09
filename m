From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.trilium-server: handleTest -> runTest
Date: Wed, 09 Jul 2025 04:14:07 +0000
Message-ID: <423693.patch.913252c5aa30@nixpkgs.nixlore.dev>
In-Reply-To: <423693@nixpkgs.nixlore.dev>
References: <423693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423693/commits/913252c5aa30fcd838d9fc9f4cf5646dab2a803e
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix      |  2 +-
 nixos/tests/trilium-server.nix | 99 +++++++++++++++++-----------------
 2 files changed, 49 insertions(+), 52 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4fd1c64693ac..b63a2c7ccd0a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1454,7 +1454,7 @@ in
   tracee = handleTestOn [ "x86_64-linux" ] ./tracee.nix { };
   trezord = runTest ./trezord.nix;
   trickster = runTest ./trickster.nix;
-  trilium-server = handleTestOn [ "x86_64-linux" ] ./trilium-server.nix { };
+  trilium-server = runTestOn [ "x86_64-linux" ] ./trilium-server.nix;
   tsm-client-gui = runTest ./tsm-client-gui.nix;
   ttyd = runTest ./web-servers/ttyd.nix;
   tt-rss = runTest ./web-apps/tt-rss.nix;
diff --git a/nixos/tests/trilium-server.nix b/nixos/tests/trilium-server.nix
index e20e38610220..e3abcec85c46 100644
--- a/nixos/tests/trilium-server.nix
+++ b/nixos/tests/trilium-server.nix
@@ -1,55 +1,52 @@
-import ./make-test-python.nix (
-  { ... }:
-  {
-    name = "trilium-server";
-    nodes = {
-      default = {
-        services.trilium-server.enable = true;
-      };
-      configured = {
-        services.trilium-server = {
-          enable = true;
-          dataDir = "/data/trilium";
-        };
+{
+  name = "trilium-server";
+  nodes = {
+    default = {
+      services.trilium-server.enable = true;
+    };
+    configured = {
+      services.trilium-server = {
+        enable = true;
+        dataDir = "/data/trilium";
       };
+    };
 
-      nginx = {
-        services.trilium-server = {
-          enable = true;
-          nginx.enable = true;
-          nginx.hostName = "trilium.example.com";
-        };
+    nginx = {
+      services.trilium-server = {
+        enable = true;
+        nginx.enable = true;
+        nginx.hostName = "trilium.example.com";
       };
     };
-
-    testScript = ''
-      start_all()
-
-      with subtest("by default works without configuration"):
-          default.wait_for_unit("trilium-server.service")
-
-      with subtest("by default available on port 8080"):
-          default.wait_for_unit("trilium-server.service")
-          default.wait_for_open_port(8080)
-          # we output to /dev/null here to avoid a python UTF-8 decode error
-          # but the check will still fail if the service doesn't respond
-          default.succeed("curl --fail -o /dev/null 127.0.0.1:8080")
-
-      with subtest("by default creates empty document"):
-          default.wait_for_unit("trilium-server.service")
-          default.succeed("test -f /var/lib/trilium/document.db")
-
-      with subtest("configured with custom data store"):
-          configured.wait_for_unit("trilium-server.service")
-          configured.succeed("test -f /data/trilium/document.db")
-
-      with subtest("nginx with custom host name"):
-          nginx.wait_for_unit("trilium-server.service")
-          nginx.wait_for_unit("nginx.service")
-
-          nginx.succeed(
-              "curl --resolve 'trilium.example.com:80:127.0.0.1' http://trilium.example.com/"
-          )
-    '';
-  }
-)
+  };
+
+  testScript = ''
+    start_all()
+
+    with subtest("by default works without configuration"):
+        default.wait_for_unit("trilium-server.service")
+
+    with subtest("by default available on port 8080"):
+        default.wait_for_unit("trilium-server.service")
+        default.wait_for_open_port(8080)
+        # we output to /dev/null here to avoid a python UTF-8 decode error
+        # but the check will still fail if the service doesn't respond
+        default.succeed("curl --fail -o /dev/null 127.0.0.1:8080")
+
+    with subtest("by default creates empty document"):
+        default.wait_for_unit("trilium-server.service")
+        default.succeed("test -f /var/lib/trilium/document.db")
+
+    with subtest("configured with custom data store"):
+        configured.wait_for_unit("trilium-server.service")
+        configured.succeed("test -f /data/trilium/document.db")
+
+    with subtest("nginx with custom host name"):
+        nginx.wait_for_unit("trilium-server.service")
+        nginx.wait_for_unit("nginx.service")
+
+        nginx.succeed(
+            "curl --resolve 'trilium.example.com:80:127.0.0.1' http://trilium.example.com/"
+        )
+  '';
+}
