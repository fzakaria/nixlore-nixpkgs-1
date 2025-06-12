From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sabnzbd: add module tests
Date: Thu, 12 Jun 2025 14:41:57 +0000
Message-ID: <416165.patch.f0255c9c2364@nixpkgs.nixlore.dev>
In-Reply-To: <416165@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165/commits/f0255c9c2364d0ba63085e34ba4a5ee7b738b047
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix      |  1 +
 nixos/tests/sabnzbd-module.nix | 75 ++++++++++++++++++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 nixos/tests/sabnzbd-module.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e8794f0cd502..16b3cdac64de 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1316,6 +1316,7 @@ in
   rustls-libssl = runTest ./rustls-libssl.nix;
   rxe = runTest ./rxe.nix;
   sabnzbd = runTest ./sabnzbd.nix;
+  sabnzbd-module = runTest ./sabnzbd-module.nix;
   samba = runTest ./samba.nix;
   samba-wsdd = runTest ./samba-wsdd.nix;
   sane = runTest ./sane.nix;
diff --git a/nixos/tests/sabnzbd-module.nix b/nixos/tests/sabnzbd-module.nix
new file mode 100644
index 000000000000..6b04049e9131
--- /dev/null
+++ b/nixos/tests/sabnzbd-module.nix
@@ -0,0 +1,75 @@
+{ lib, ... }:
+{
+  name = "sabnzbd";
+  meta.maintainers = with lib.maintainers; [ jojosch ];
+
+  node.pkgsReadOnly = false;
+
+  nodes.machine =
+    { pkgs, lib, ... }:
+    {
+      services.sabnzbd = {
+        enable = true;
+        secretFiles = [
+          (pkgs.writeText "secret-a.toml" ''
+            [servers]
+            [[example.com]]
+            required=1
+            priority=2
+          '')
+          (pkgs.writeText "secret-b.toml" ''
+            [servers]
+            [[example.com]]
+            enable=1
+            priority=5
+          '')
+        ];
+        settings = {
+          misc = {
+            html_login = false;
+            inet_exposure = "api (full)";
+            api_key = "123456";
+          };
+          servers."example.com" = {
+            enable = false;
+            required = false;
+            optional = true;
+            displayname = "example.com";
+            host = "example.com";
+            name = "example.com";
+          };
+        };
+      };
+
+      environment.systemPackages = [
+        pkgs.jq
+        (pkgs.writeScriptBin "do_test" ''
+          set -euxo pipefail
+
+          misc_url="http://127.0.0.1:8080/api?mode=get_config&section=misc&output=json&apikey=123456"
+          servers_url="http://127.0.0.1:8080/api?mode=get_config&section=servers&output=json&apikey=123456"
+
+          [[ $(curl $misc_url | jq .config.misc.inet_exposure) == 3 ]]
+          [[ $(curl $misc_url | jq .config.misc.html_login) == "false" ]]
+
+          [[ $(curl $servers_url | jq .config.servers[0].enable) == 1 ]]
+          [[ $(curl $servers_url | jq .config.servers[0].required) == 1 ]]
+          [[ $(curl $servers_url | jq .config.servers[0].optional) == 1 ]]
+          [[ $(curl $servers_url | jq .config.servers[0].priority) == 5 ]]
+        '')
+      ];
+
+      # unrar is unfree
+      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "unrar" ];
+    };
+
+  testScript = ''
+
+    machine.wait_for_unit("sabnzbd.service")
+    machine.wait_until_succeeds(
+        "curl --fail -L http://localhost:8080/"
+    )
+
+    machine.succeed("do_test")
+  '';
+}
