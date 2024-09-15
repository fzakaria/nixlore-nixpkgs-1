From: =?utf-8?q?Aurimas_Bla=C5=BEulionis?= <0x60@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixosTests.syncthing: define test for declarative folders
Date: Sun, 15 Sep 2024 20:16:10 +0000
Message-ID: <342138.patch.137b008b5e5b@nixpkgs.nixlore.dev>
In-Reply-To: <342138@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138/commits/137b008b5e5b31c08cbc56e15ae86cdf5880393d
X-GitHub-Login: h33p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/syncthing/folders.nix | 69 +++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 nixos/tests/syncthing/folders.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9787f2814ed4..7ce5818b50ef 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -945,6 +945,7 @@ in {
   syncthing-no-settings = handleTest ./syncthing/no-settings.nix {};
   syncthing-init = handleTest ./syncthing/init.nix {};
   syncthing-many-devices = handleTest ./syncthing/many-devices.nix {};
+  syncthing-folders = handleTest ./syncthing/folders.nix {};
   syncthing-relay = handleTest ./syncthing-relay.nix {};
   sysinit-reactivation = runTest ./sysinit-reactivation.nix;
   systemd = handleTest ./systemd.nix {};
diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
new file mode 100644
index 000000000000..5914aacf0b2a
--- /dev/null
+++ b/nixos/tests/syncthing/folders.nix
@@ -0,0 +1,69 @@
+import ../make-test-python.nix (
+  { lib, pkgs, ... }:
+  let
+    genNodeId =
+      name:
+      pkgs.runCommand "syncthing-test-certs-${name}" { } ''
+        mkdir -p $out
+        ${pkgs.syncthing}/bin/syncthing generate --config=$out
+        ${pkgs.libxml2}/bin/xmllint --xpath 'string(configuration/device/@id)' $out/config.xml > $out/id
+      '';
+    idA = genNodeId "a";
+    idB = genNodeId "b";
+  in
+  {
+    name = "syncthing";
+    meta.maintainers = with pkgs.lib.maintainers; [ zarelit ];
+
+    nodes = {
+      a = {
+        services.syncthing = {
+          enable = true;
+          openDefaultPorts = true;
+          cert = "${idA}/cert.pem";
+          key = "${idA}/key.pem";
+          settings = {
+            devices.b = {
+              id = lib.fileContents "${idB}/id";
+            };
+            folders.foo = {
+              path = "/var/lib/syncthing/foo";
+              devices = [ "b" ];
+            };
+          };
+        };
+      };
+      b = {
+        services.syncthing = {
+          enable = true;
+          openDefaultPorts = true;
+          cert = "${idB}/cert.pem";
+          key = "${idB}/key.pem";
+          settings = {
+            devices.a = {
+              id = lib.fileContents "${idA}/id";
+            };
+            folders.foo = {
+              path = "/var/lib/syncthing/foo";
+              devices = [ "a" ];
+            };
+          };
+        };
+      };
+    };
+
+    testScript = ''
+      start_all()
+      a.wait_for_unit("syncthing.service")
+      b.wait_for_unit("syncthing.service")
+      a.wait_for_open_port(22000)
+      b.wait_for_open_port(22000)
+      a.wait_for_file("/var/lib/syncthing/foo")
+      b.wait_for_file("/var/lib/syncthing/foo")
+      a.succeed("echo a2b > /var/lib/syncthing/foo/a2b")
+      b.succeed("echo b2a > /var/lib/syncthing/foo/b2a")
+      a.wait_for_file("/var/lib/syncthing/foo/b2a")
+      b.wait_for_file("/var/lib/syncthing/foo/a2b")
+    '';
+  }
+)
