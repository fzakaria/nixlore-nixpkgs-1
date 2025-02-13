From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] nixosTests/rss-bridge: improve and add caddy
Date: Thu, 13 Feb 2025 22:05:43 +0000
Message-ID: <381874.patch.874d00ecf44f@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/874d00ecf44ff941889a24b04c678e5946bf2389
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  2 +-
 nixos/tests/web-apps/rss-bridge.nix         | 22 ----------------
 nixos/tests/web-apps/rss-bridge/caddy.nix   | 28 +++++++++++++++++++++
 nixos/tests/web-apps/rss-bridge/default.nix |  5 ++++
 nixos/tests/web-apps/rss-bridge/nginx.nix   | 27 ++++++++++++++++++++
 pkgs/by-name/rs/rss-bridge/package.nix      |  2 +-
 6 files changed, 62 insertions(+), 24 deletions(-)
 delete mode 100644 nixos/tests/web-apps/rss-bridge.nix
 create mode 100644 nixos/tests/web-apps/rss-bridge/caddy.nix
 create mode 100644 nixos/tests/web-apps/rss-bridge/default.nix
 create mode 100644 nixos/tests/web-apps/rss-bridge/nginx.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cb7f599eb6ea..a33e4ee8fdd4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -921,7 +921,7 @@ in {
   rshim = handleTest ./rshim.nix {};
   rspamd = handleTest ./rspamd.nix {};
   rspamd-trainer = handleTest ./rspamd-trainer.nix {};
-  rss-bridge = handleTest ./web-apps/rss-bridge.nix {};
+  rss-bridge = handleTest ./web-apps/rss-bridge {};
   rss2email = handleTest ./rss2email.nix {};
   rstudio-server = handleTest ./rstudio-server.nix {};
   rsyncd = handleTest ./rsyncd.nix {};
diff --git a/nixos/tests/web-apps/rss-bridge.nix b/nixos/tests/web-apps/rss-bridge.nix
deleted file mode 100644
index 16ab6cd8b584..000000000000
--- a/nixos/tests/web-apps/rss-bridge.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "rss-bridge";
-  meta.maintainers = with pkgs.lib.maintainers; [ mynacol ];
-
-  nodes.machine =
-    { ... }:
-    {
-      services.rss-bridge = {
-        enable = true;
-      };
-    };
-
-  testScript = ''
-    start_all()
-    machine.wait_for_unit("nginx.service")
-    machine.wait_for_unit("phpfpm-rss-bridge.service")
-
-    # check for successful feed download
-    machine.succeed("curl -sS -f 'http://localhost/?action=display&bridge=DemoBridge&context=testCheckbox&format=Atom'")
-  '';
-}
diff --git a/nixos/tests/web-apps/rss-bridge/caddy.nix b/nixos/tests/web-apps/rss-bridge/caddy.nix
new file mode 100644
index 000000000000..4e1d9b9347c9
--- /dev/null
+++ b/nixos/tests/web-apps/rss-bridge/caddy.nix
@@ -0,0 +1,28 @@
+import ../../make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "rss-bridge-caddy";
+    meta.maintainers = with lib.maintainers; [ mynacol ];
+
+    nodes.machine =
+      { ... }:
+      {
+        services.rss-bridge = {
+          enable = true;
+          webserver = "caddy";
+          virtualHost = "localhost:80";
+          config.system.enabled_bridges = [ "DemoBridge" ];
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("caddy.service")
+      machine.wait_for_unit("phpfpm-rss-bridge.service")
+      machine.wait_for_open_port(80)
+
+      # check for successful feed download
+      response = machine.succeed("curl -f 'http://localhost:80/?action=display&bridge=DemoBridge&context=testCheckbox&format=Atom'")
+      assert '<title type="html">Test</title>' in response, "Feed didn't load successfully"
+    '';
+  }
+)
diff --git a/nixos/tests/web-apps/rss-bridge/default.nix b/nixos/tests/web-apps/rss-bridge/default.nix
new file mode 100644
index 000000000000..fe3e9a5cd897
--- /dev/null
+++ b/nixos/tests/web-apps/rss-bridge/default.nix
@@ -0,0 +1,5 @@
+{ system, pkgs, ... }:
+{
+  nginx = import ./nginx.nix { inherit system pkgs; };
+  caddy = import ./caddy.nix { inherit system pkgs; };
+}
diff --git a/nixos/tests/web-apps/rss-bridge/nginx.nix b/nixos/tests/web-apps/rss-bridge/nginx.nix
new file mode 100644
index 000000000000..78f3fd77aa2f
--- /dev/null
+++ b/nixos/tests/web-apps/rss-bridge/nginx.nix
@@ -0,0 +1,27 @@
+import ../../make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "rss-bridge-nginx";
+    meta.maintainers = with lib.maintainers; [ mynacol ];
+
+    nodes.machine =
+      { ... }:
+      {
+        services.rss-bridge = {
+          enable = true;
+          webserver = "nginx";
+          config.system.enabled_bridges = [ "DemoBridge" ];
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("nginx.service")
+      machine.wait_for_unit("phpfpm-rss-bridge.service")
+      machine.wait_for_open_port(80)
+
+      # check for successful feed download
+      response = machine.succeed("curl -f 'http://localhost:80/?action=display&bridge=DemoBridge&context=testCheckbox&format=Atom'")
+      assert '<title type="html">Test</title>' in response, "Feed didn't load successfully"
+    '';
+  }
+)
diff --git a/pkgs/by-name/rs/rss-bridge/package.nix b/pkgs/by-name/rs/rss-bridge/package.nix
index 0baedb8dc21e..c622a937a19d 100644
--- a/pkgs/by-name/rs/rss-bridge/package.nix
+++ b/pkgs/by-name/rs/rss-bridge/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     tests = {
-      basic-functionality = nixosTests.rss-bridge;
+      inherit (nixosTests.rss-bridge) caddy nginx;
     };
     updateScript = nix-update-script { };
   };
