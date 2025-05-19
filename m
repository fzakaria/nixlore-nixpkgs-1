From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/pdns-recursor: test old-settings
Date: Mon, 19 May 2025 08:30:56 +0000
Message-ID: <408645.patch.77406f7c0955@nixpkgs.nixlore.dev>
In-Reply-To: <408645@nixpkgs.nixlore.dev>
References: <408645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408645/commits/77406f7c09552ba80446c726542e247e22d25fca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13accc23b088b7f721e76afd39adaa4e5aa01409)
---
 nixos/tests/all-tests.nix     |  2 +-
 nixos/tests/pdns-recursor.nix | 35 ++++++++++++++++++++---------------
 2 files changed, 21 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bd191334efe8..f28dd70c29e9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1018,7 +1018,7 @@ in
   paperless = handleTest ./paperless.nix { };
   parsedmarc = handleTest ./parsedmarc { };
   password-option-override-ordering = handleTest ./password-option-override-ordering.nix { };
-  pdns-recursor = handleTest ./pdns-recursor.nix { };
+  pdns-recursor = runTest ./pdns-recursor.nix;
   pds = handleTest ./pds.nix { };
   peerflix = handleTest ./peerflix.nix { };
   peering-manager = handleTest ./web-apps/peering-manager.nix { };
diff --git a/nixos/tests/pdns-recursor.nix b/nixos/tests/pdns-recursor.nix
index 42a227ae8eb5..0c326d7db965 100644
--- a/nixos/tests/pdns-recursor.nix
+++ b/nixos/tests/pdns-recursor.nix
@@ -1,20 +1,25 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "powerdns-recursor";
+{ lib, pkgs, ... }:
 
-    nodes.server =
-      { ... }:
-      {
-        services.pdns-recursor.enable = true;
-        services.pdns-recursor.exportHosts = true;
-        networking.hosts."192.0.2.1" = [ "example.com" ];
-      };
+{
+  name = "powerdns-recursor";
+  meta.maintainers = with lib.maintainers; [ rnhmjoj ];
 
-    testScript = ''
+  nodes.server = {
+    services.pdns-recursor.enable = true;
+    services.pdns-recursor.exportHosts = true;
+    services.pdns-recursor.old-settings.dnssec-log-bogus = true;
+    networking.hosts."192.0.2.1" = [ "example.com" ];
+  };
+
+  testScript = ''
+    with subtest("pdns-recursor is running"):
       server.wait_for_unit("pdns-recursor")
       server.wait_for_open_port(53)
+
+    with subtest("can resolve names"):
       assert "192.0.2.1" in server.succeed("host example.com localhost")
-    '';
-  }
-)
+
+    with subtest("old-settings have been merged in"):
+      server.succeed("${lib.getExe pkgs.yq-go} -e .dnssec.log_bogus /etc/pdns-recursor/recursor.yml")
+  '';
+}
