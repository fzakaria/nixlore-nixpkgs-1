From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.samba: migrate to runTest
Date: Wed, 16 Apr 2025 12:24:27 +0000
Message-ID: <399183.patch.bd49230ea464@nixpkgs.nixlore.dev>
In-Reply-To: <399183@nixpkgs.nixlore.dev>
References: <399183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399183/commits/bd49230ea4640dc22f167777f31195e443c0451a
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/samba.nix     | 78 +++++++++++++++++++--------------------
 2 files changed, 39 insertions(+), 41 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8e83095a7ded..d794191df976 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1175,7 +1175,7 @@ in
   rustls-libssl = handleTest ./rustls-libssl.nix { };
   rxe = handleTest ./rxe.nix { };
   sabnzbd = handleTest ./sabnzbd.nix { };
-  samba = handleTest ./samba.nix { };
+  samba = runTest ./samba.nix;
   samba-wsdd = handleTest ./samba-wsdd.nix { };
   sane = handleTest ./sane.nix { };
   sanoid = handleTest ./sanoid.nix { };
diff --git a/nixos/tests/samba.nix b/nixos/tests/samba.nix
index 96f63730b613..b9f2f1384559 100644
--- a/nixos/tests/samba.nix
+++ b/nixos/tests/samba.nix
@@ -1,50 +1,48 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  {
-    name = "samba";
+{ lib, ... }:
+{
+  name = "samba";
 
-    meta.maintainers = [ lib.maintainers.anthonyroussel ];
+  meta.maintainers = [ lib.maintainers.anthonyroussel ];
 
-    nodes = {
-      client =
-        { ... }:
-        {
-          virtualisation.fileSystems = {
-            "/public" = {
-              fsType = "cifs";
-              device = "//server/public";
-              options = [ "guest" ];
-            };
+  nodes = {
+    client =
+      { ... }:
+      {
+        virtualisation.fileSystems = {
+          "/public" = {
+            fsType = "cifs";
+            device = "//server/public";
+            options = [ "guest" ];
           };
         };
+      };
 
-      server =
-        { ... }:
-        {
-          services.samba = {
-            enable = true;
-            openFirewall = true;
-            settings = {
-              "public" = {
-                "path" = "/public";
-                "read only" = true;
-                "browseable" = "yes";
-                "guest ok" = "yes";
-                "comment" = "Public samba share.";
-              };
+    server =
+      { ... }:
+      {
+        services.samba = {
+          enable = true;
+          openFirewall = true;
+          settings = {
+            "public" = {
+              "path" = "/public";
+              "read only" = true;
+              "browseable" = "yes";
+              "guest ok" = "yes";
+              "comment" = "Public samba share.";
             };
           };
         };
-    };
+      };
+  };
 
-    testScript = ''
-      server.start()
-      server.wait_for_unit("samba.target")
-      server.succeed("mkdir -p /public; echo bar > /public/foo")
+  testScript = ''
+    server.start()
+    server.wait_for_unit("samba.target")
+    server.succeed("mkdir -p /public; echo bar > /public/foo")
 
-      client.start()
-      client.wait_for_unit("remote-fs.target")
-      client.succeed("[[ $(cat /public/foo) = bar ]]")
-    '';
-  }
-)
+    client.start()
+    client.wait_for_unit("remote-fs.target")
+    client.succeed("[[ $(cat /public/foo) = bar ]]")
+  '';
+}
