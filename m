From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.lighttpd: migrate to runTest
Date: Fri, 04 Apr 2025 12:15:47 +0000
Message-ID: <396014.patch.8f0d4225d4ac@nixpkgs.nixlore.dev>
In-Reply-To: <396014@nixpkgs.nixlore.dev>
References: <396014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396014/commits/8f0d4225d4aca60386844933164e92b6660d00b3
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/lighttpd.nix  | 42 +++++++++++++++++++--------------------
 2 files changed, 21 insertions(+), 23 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9ee7f01fef1b..2c6fa25761a4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -703,7 +703,7 @@ in
   libvirtd = handleTest ./libvirtd.nix { };
   lidarr = handleTest ./lidarr.nix { };
   lightdm = handleTest ./lightdm.nix { };
-  lighttpd = handleTest ./lighttpd.nix { };
+  lighttpd = runTest ./lighttpd.nix;
   limesurvey = handleTest ./limesurvey.nix { };
   limine = import ./limine { inherit runTest; };
   listmonk = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./listmonk.nix { };
diff --git a/nixos/tests/lighttpd.nix b/nixos/tests/lighttpd.nix
index 271dc19ef68c..db08fdf3de22 100644
--- a/nixos/tests/lighttpd.nix
+++ b/nixos/tests/lighttpd.nix
@@ -1,25 +1,23 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "lighttpd";
-    meta.maintainers = with lib.maintainers; [ bjornfor ];
+{ lib, pkgs, ... }:
+{
+  name = "lighttpd";
+  meta.maintainers = with lib.maintainers; [ bjornfor ];
 
-    nodes = {
-      server = {
-        services.lighttpd.enable = true;
-        services.lighttpd.document-root = pkgs.runCommand "document-root" { } ''
-          mkdir -p "$out"
-          echo "hello nixos test" > "$out/file.txt"
-        '';
-      };
+  nodes = {
+    server = {
+      services.lighttpd.enable = true;
+      services.lighttpd.document-root = pkgs.runCommand "document-root" { } ''
+        mkdir -p "$out"
+        echo "hello nixos test" > "$out/file.txt"
+      '';
     };
+  };
 
-    testScript = ''
-      start_all()
-      server.wait_for_unit("lighttpd.service")
-      res = server.succeed("curl --fail http://localhost/file.txt")
-      assert "hello nixos test" in res, f"bad server response: '{res}'"
-      server.succeed("systemctl reload lighttpd")
-    '';
-  }
-)
+  testScript = ''
+    start_all()
+    server.wait_for_unit("lighttpd.service")
+    res = server.succeed("curl --fail http://localhost/file.txt")
+    assert "hello nixos test" in res, f"bad server response: '{res}'"
+    server.succeed("systemctl reload lighttpd")
+  '';
+}
