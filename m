From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests.bind: coverage for reloading config
Date: Thu, 26 Oct 2023 07:10:29 +0000
Message-ID: <263517.patch.0c8aa01bd7c9@nixpkgs.nixlore.dev>
In-Reply-To: <263517@nixpkgs.nixlore.dev>
References: <263517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263517/commits/0c8aa01bd7c9e807a986d1bdb494000f3bf8dd24
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bind.nix | 52 +++++++++++++++++++++++++++-----------------
 1 file changed, 32 insertions(+), 20 deletions(-)

diff --git a/nixos/tests/bind.nix b/nixos/tests/bind.nix
index 15accbd49db4..01393398286e 100644
--- a/nixos/tests/bind.nix
+++ b/nixos/tests/bind.nix
@@ -1,28 +1,40 @@
-import ./make-test-python.nix {
+import ./make-test-python.nix ({ pkgs, lib, ... }:
+let
+  zoneTmpl = addr: lib.singleton {
+    name = ".";
+    master = true;
+    file = pkgs.writeText "root.zone" ''
+      $TTL 3600
+      . IN SOA ns.example.org. admin.example.org. ( 1 3h 1h 1w 1d )
+      . IN NS ns.example.org.
+
+      ns.example.org. IN A    192.168.0.${addr}
+      ns.example.org. IN AAAA abcd::${addr}
+
+      ${addr}.0.168.192.in-addr.arpa IN PTR ns.example.org.
+    '';
+  };
+in
+{
   name = "bind";
 
-  nodes.machine = { pkgs, lib, ... }: {
+  nodes.machine = { ... }: {
     services.bind.enable = true;
     services.bind.extraOptions = "empty-zones-enable no;";
-    services.bind.zones = lib.singleton {
-      name = ".";
-      master = true;
-      file = pkgs.writeText "root.zone" ''
-        $TTL 3600
-        . IN SOA ns.example.org. admin.example.org. ( 1 3h 1h 1w 1d )
-        . IN NS ns.example.org.
+    services.bind.zones = zoneTmpl "1";
 
-        ns.example.org. IN A    192.168.0.1
-        ns.example.org. IN AAAA abcd::1
-
-        1.0.168.192.in-addr.arpa IN PTR ns.example.org.
-      '';
+    specialisation.daemonReload.configuration = {
+      services.bind.zones = lib.mkForce (zoneTmpl "2");
     };
+
   };
 
-  testScript = ''
-    machine.wait_for_unit("bind.service")
-    machine.wait_for_open_port(53)
-    machine.succeed("host 192.168.0.1 127.0.0.1 | grep -qF ns.example.org")
-  '';
-}
+  testScript = { nodes, ... }:
+    ''
+      machine.wait_for_unit("bind.service")
+      machine.wait_for_open_port(53)
+      machine.succeed("host 192.168.0.1 127.0.0.1 | grep -qF ns.example.org")
+      machine.succeed("${nodes.machine.system.build.toplevel}/specialisation/daemonReload/bin/switch-to-configuration test >&2")
+      machine.succeed("host 192.168.0.2 127.0.0.1 | grep -qF ns.example.org")
+    '';
+})
