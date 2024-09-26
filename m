From: "nanoyaki" <hanakretzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/lavalink: add nixos test
Date: Thu, 26 Sep 2024 16:33:02 +0000
Message-ID: <344687.patch.91b4c97cef42@nixpkgs.nixlore.dev>
In-Reply-To: <344687@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687/commits/91b4c97cef42a7de27bdc38d9da0dc8c3c2dee1b
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/lavalink.nix  | 43 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 nixos/tests/lavalink.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3fea2e23d8d6..4716614cd20f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -713,6 +713,7 @@ in
   languagetool = handleTest ./languagetool.nix { };
   lanraragi = handleTest ./lanraragi.nix { };
   latestKernel.login = handleTest ./login.nix { latestKernel = true; };
+  lavalink = runTest ./lavalink.nix;
   leaps = handleTest ./leaps.nix { };
   lemmy = handleTest ./lemmy.nix { };
   libinput = handleTest ./libinput.nix { };
diff --git a/nixos/tests/lavalink.nix b/nixos/tests/lavalink.nix
new file mode 100644
index 000000000000..878f05094190
--- /dev/null
+++ b/nixos/tests/lavalink.nix
@@ -0,0 +1,43 @@
+{ lib, ... }:
+
+let
+  password = "s3cRe!p4SsW0rD";
+in
+
+{
+  name = "lavalink";
+  meta.maintainers = with lib.maintainers; [ nanoyaki ];
+
+  nodes = {
+    machine = {
+      services.lavalink = {
+        enable = true;
+        port = 1234;
+        inherit password;
+      };
+    };
+    machine2 =
+      { pkgs, ... }:
+      {
+        services.lavalink = {
+          enable = true;
+          port = 1235;
+          environmentFile = "${pkgs.writeText "passwordEnvFile" ''
+            LAVALINK_SERVER_PASSWORD=${password}
+          ''}";
+        };
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("lavalink.service")
+    machine.wait_for_open_port(1234)
+    machine.succeed("curl --header \"User-Id: 1204475253028429844\" --header \"Client-Name: shoukaku/4.1.1\" --header \"Authorization: ${password}\" http://localhost:1234/v4/info --fail -v")
+
+    machine2.wait_for_unit("lavalink.service")
+    machine2.wait_for_open_port(1235)
+    machine2.succeed("curl --header \"User-Id: 1204475253028429844\" --header \"Client-Name: shoukaku/4.1.1\" --header \"Authorization: ${password}\" http://localhost:1235/v4/info --fail -v")
+  '';
+}
