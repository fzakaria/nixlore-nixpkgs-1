From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.containers-reloadable: Check whether the container is restarted or reloaded
Date: Tue, 30 Apr 2024 08:28:52 +0000
Message-ID: <307951.patch.d8e612fc8a52@nixpkgs.nixlore.dev>
In-Reply-To: <307951@nixpkgs.nixlore.dev>
References: <307951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307951/commits/d8e612fc8a526cb6d75fc82c74172826dc5c35f9
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-reloadable.nix | 31 +++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/containers-reloadable.nix b/nixos/tests/containers-reloadable.nix
index 876e62c1da9e..0d754f0a1722 100644
--- a/nixos/tests/containers-reloadable.nix
+++ b/nixos/tests/containers-reloadable.nix
@@ -41,11 +41,22 @@ in {
         services.nginx.enable = true;
       };
     };
+    client_c3 = { lib, ... }: {
+      imports = [ client_base ];
+
+      # influence container creation to force a restart
+      containers.test1.extraVeths.veth = {};
+      containers.test1.config = {
+        environment.etc.check.text = lib.mkForce "client_c3";
+        services.nginx.enable = true;
+      };
+    };
   };
 
   testScript = {nodes, ...}: let
-    c1System = nodes.client_c1.config.system.build.toplevel;
-    c2System = nodes.client_c2.config.system.build.toplevel;
+    c1System = nodes.client_c1.system.build.toplevel;
+    c2System = nodes.client_c2.system.build.toplevel;
+    c3System = nodes.client_c3.system.build.toplevel;
   in ''
     client.start()
     client.wait_for_unit("default.target")
@@ -53,19 +64,31 @@ in {
     assert "client_base" in client.succeed("nixos-container run test1 cat /etc/check")
 
     with subtest("httpd is available after activating config1"):
+        out = client.succeed("${c1System}/bin/switch-to-configuration test 2>&1 | tee -a /dev/stderr")
+        assert 'reloading the following units: container@test1.service' in out
         client.succeed(
-            "${c1System}/bin/switch-to-configuration test >&2",
             "[[ $(nixos-container run test1 cat /etc/check) == client_c1 ]] >&2",
             "systemctl status httpd -M test1 >&2",
         )
 
     with subtest("httpd is not available any longer after switching to config2"):
+        out = client.succeed("${c2System}/bin/switch-to-configuration test 2>&1 | tee -a /dev/stderr")
+        assert 'reloading the following units: container@test1.service' in out
         client.succeed(
-            "${c2System}/bin/switch-to-configuration test >&2",
             "[[ $(nixos-container run test1 cat /etc/check) == client_c2 ]] >&2",
             "systemctl status nginx -M test1 >&2",
         )
         client.fail("systemctl status httpd -M test1 >&2")
+
+    with subtest("container is restarted when switching to config3"):
+        out = client.succeed("${c3System}/bin/switch-to-configuration test 2>&1 | tee -a /dev/stderr")
+        assert 'stopping the following units: container@test1.service' in out
+        assert 'starting the following units: container@test1.service' in out
+        client.succeed(
+            "[[ $(nixos-container run test1 cat /etc/check) == client_c3 ]] >&2",
+            "systemctl status nginx -M test1 >&2",
+            "ip link show veth >&2",
+        )
   '';
 
 })
