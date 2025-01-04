From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/zipline: init
Date: Sat, 04 Jan 2025 15:43:41 +0000
Message-ID: <370878.patch.c48390017c1f@nixpkgs.nixlore.dev>
In-Reply-To: <370878@nixpkgs.nixlore.dev>
References: <370878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370878/commits/c48390017c1f4e3ff7e913e7fe095d7a18ba53fa
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/zipline.nix             | 48 +++++++++++++++++++++++++++++
 pkgs/by-name/zi/zipline/package.nix |  5 +++
 3 files changed, 54 insertions(+)
 create mode 100644 nixos/tests/zipline.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index be546f2acc3a..e8c18d977c8f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1194,6 +1194,7 @@ in {
   zeronet-conservancy = handleTest ./zeronet-conservancy.nix {};
   zfs = handleTest ./zfs.nix {};
   zigbee2mqtt = handleTest ./zigbee2mqtt.nix {};
+  zipline = handleTest ./zipline.nix {};
   zoneminder = handleTest ./zoneminder.nix {};
   zookeeper = handleTest ./zookeeper.nix {};
   zram-generator = handleTest ./zram-generator.nix {};
diff --git a/nixos/tests/zipline.nix b/nixos/tests/zipline.nix
new file mode 100644
index 000000000000..a9c1252bd29b
--- /dev/null
+++ b/nixos/tests/zipline.nix
@@ -0,0 +1,48 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+  {
+    name = "zipline";
+    meta.maintainers = with lib.maintainers; [ defelo ];
+
+    nodes.machine = {
+      services.zipline = {
+        enable = true;
+        settings = {
+          CORE_HOST = "127.0.0.1";
+          CORE_PORT = 8000;
+        };
+        environmentFiles = [
+          (builtins.toFile "zipline.env" ''
+            CORE_SECRET=testsecret
+          '')
+        ];
+      };
+
+      networking.hosts."127.0.0.1" = [ "zipline.local" ];
+    };
+
+    testScript = ''
+      import json
+      import re
+
+      machine.wait_for_unit("zipline.service")
+      machine.wait_for_open_port(8000)
+
+      resp = machine.succeed("curl zipline.local:8000/api/auth/login -v -X POST -H 'Content-Type: application/json' -d '{\"username\": \"administrator\", \"password\": \"password\"}' 2>&1")
+      assert json.loads(resp.splitlines()[-1]) == {"success": True}
+
+      assert (cookie := re.search(r"(?m)^< Set-Cookie: ([^;]*)", resp))
+      resp = machine.succeed(f"curl zipline.local:8000/api/user/token -H 'Cookie: {cookie[1]}' -X PATCH")
+      token = json.loads(resp)["success"]
+
+      resp = machine.succeed(f"curl zipline.local:8000/api/shorten -H 'Authorization: {token}' -X POST -H 'Content-Type: application/json' -d '{{\"url\": \"https://nixos.org/\", \"vanity\": \"nixos\"}}'")
+      url = json.loads(resp)["url"]
+      assert url == "http://zipline.local:8000/go/nixos"
+
+      resp = machine.succeed(f"curl -I {url}")
+      assert re.search(r"(?m)^HTTP/1.1 302 Found\r?$", resp)
+      assert (location := re.search(r"(?mi)^location: (.+?)\r?$", resp))
+      assert location[1] == "https://nixos.org/"
+    '';
+  }
+)
diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 793d10a49241..005feae23c28 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -12,6 +12,7 @@
   ffmpeg,
   python3,
   vips,
+  nixosTests,
 }:
 
 let
@@ -134,6 +135,10 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  passthru = {
+    tests = { inherit (nixosTests) zipline; };
+  };
+
   meta = {
     description = "ShareX/file upload server that is easy to use, packed with features, and with an easy setup";
     changelog = "https://github.com/diced/zipline/releases/tag/v${finalAttrs.version}";
