From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paretosecurity: 0.0.91 -> 0.0.92
Date: Wed, 02 Apr 2025 14:14:12 +0000
Message-ID: <395498.patch.196d9b74422e@nixpkgs.nixlore.dev>
In-Reply-To: <395498@nixpkgs.nixlore.dev>
References: <395498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395498/commits/196d9b74422e9eb5ebe1b4eb893fb9330bb0a334
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a test for linking a device to a team.

(cherry picked from commit 6918b78ad9d83a9640d2406a6f401bc0cee22cf1)
---
 nixos/tests/paretosecurity.nix | 52 ++++++++++++++++++++++++++++++++--
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/paretosecurity.nix b/nixos/tests/paretosecurity.nix
index 176b6768270b..164e4a3e484d 100644
--- a/nixos/tests/paretosecurity.nix
+++ b/nixos/tests/paretosecurity.nix
@@ -4,11 +4,42 @@
   meta.maintainers = [ lib.maintainers.zupo ];
 
   nodes.terminal =
-    { config, pkgs, ... }:
+    { config, pkgs, lib, ... }:
+    let
+      # Create a patched version of the package that points to the local dashboard
+      # for easier testing
+      patchedPareto = pkgs.paretosecurity.overrideAttrs (oldAttrs: {
+        postPatch = ''
+          substituteInPlace team/report.go \
+            --replace 'const reportURL = "https://dash.paretosecurity.com"' \
+                      'const reportURL = "http://dashboard"'
+        '';
+      });
+    in
     {
       imports = [ ./common/user-account.nix ];
 
-      services.paretosecurity.enable = true;
+      services.paretosecurity = {
+        enable = true;
+        package = patchedPareto;
+      };
+
+    };
+
+  nodes.dashboard =
+    { config, pkgs, ... }:
+    {
+      networking.firewall.allowedTCPPorts = [ 80 ];
+
+      services.nginx = {
+        enable = true;
+        virtualHosts."dashboard" = {
+          locations."/api/v1/team/".extraConfig = ''
+            add_header Content-Type application/json;
+            return 200 '{"message": "Linked device."}';
+          '';
+        };
+      };
     };
 
   nodes.xfce =
@@ -38,6 +69,14 @@
   enableOCR = true;
 
   testScript = ''
+    # start networking
+    for m in [terminal, dashboard]:
+      m.systemctl("start network-online.target")
+      m.wait_for_unit("network-online.target")
+
+    # paretosecurity expects .config to exist
+    terminal.succeed("su -- alice -c 'mkdir /home/alice/.config'")
+
     terminal.succeed(
       "su -- alice -c 'paretosecurity check"
       # Disable some checks that need intricate test setup so that this test
@@ -51,6 +90,15 @@
       + "'"
     )
 
+    terminal.succeed("su -- alice -c 'paretosecurity link"
+    + " paretosecurity://enrollTeam/?token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9."
+    + "eyJ0b2tlbiI6ImR1bW15LXRva2VuIiwidGVhbUlEIjoiZHVtbXktdGVhbS1pZCIsImlhdCI6"
+    + "MTcwMDAwMDAwMCwiZXhwIjoxOTAwMDAwMDAwfQ.WgnL6_S0EBJHwF1wEVUG8GtIcoVvK5IjWbZpUeZr4Qw'")
+
+    config = terminal.succeed("cat /home/alice/.config/pareto.toml")
+    assert 'AuthToken = "dummy-token"' in config
+    assert 'TeamID = "dummy-team-id"' in config
+
     xfce.wait_for_x()
     xfce.succeed("xdotool mousemove 850 10")
     xfce.wait_for_text("Pareto Security")
