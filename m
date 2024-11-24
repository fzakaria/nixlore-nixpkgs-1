From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/monado: nixfmt
Date: Sun, 24 Nov 2024 12:27:04 +0000
Message-ID: <358702.patch.443aea210cfe@nixpkgs.nixlore.dev>
In-Reply-To: <358702@nixpkgs.nixlore.dev>
References: <358702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358702/commits/443aea210cfe6fa608c60a95d98e25802e258eaa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 969ad19f9de5082630e706db37a838c04be138eb)
---
 nixos/tests/monado.nix | 68 ++++++++++++++++++++++--------------------
 1 file changed, 36 insertions(+), 32 deletions(-)

diff --git a/nixos/tests/monado.nix b/nixos/tests/monado.nix
index 6f0d27ee4245..2fb94468a2bb 100644
--- a/nixos/tests/monado.nix
+++ b/nixos/tests/monado.nix
@@ -1,39 +1,43 @@
-import ./make-test-python.nix ({ pkgs, ... }: {
-  name = "monado";
+import ./make-test-python.nix (
+  { pkgs, ... }:
+  {
+    name = "monado";
 
-  nodes.machine =
-    { pkgs, ... }:
+    nodes.machine =
+      { pkgs, ... }:
 
-    {
-      hardware.graphics.enable = true;
-      users.users.alice = {
-        isNormalUser = true;
-        uid = 1000;
-      };
+      {
+        hardware.graphics.enable = true;
+        users.users.alice = {
+          isNormalUser = true;
+          uid = 1000;
+        };
 
-      services.monado = {
-        enable = true;
-        defaultRuntime = true;
-      };
-      # Stop Monado from probing for any hardware
-      systemd.user.services.monado.environment.SIMULATED_ENABLE = "1";
+        services.monado = {
+          enable = true;
+          defaultRuntime = true;
+        };
+        # Stop Monado from probing for any hardware
+        systemd.user.services.monado.environment.SIMULATED_ENABLE = "1";
 
-      environment.systemPackages = with pkgs; [ openxr-loader ];
-    };
+        environment.systemPackages = with pkgs; [ openxr-loader ];
+      };
 
-  testScript = { nodes, ... }:
-    let
-      userId = toString nodes.machine.users.users.alice.uid;
-      runtimePath = "/run/user/${userId}";
-    in
-    ''
-      machine.succeed("loginctl enable-linger alice")
-      machine.wait_for_unit("user@${userId}.service")
+    testScript =
+      { nodes, ... }:
+      let
+        userId = toString nodes.machine.users.users.alice.uid;
+        runtimePath = "/run/user/${userId}";
+      in
+      ''
+        machine.succeed("loginctl enable-linger alice")
+        machine.wait_for_unit("user@${userId}.service")
 
-      machine.wait_for_unit("monado.socket", "alice")
-      machine.systemctl("start monado.service", "alice")
-      machine.wait_for_unit("monado.service", "alice")
+        machine.wait_for_unit("monado.socket", "alice")
+        machine.systemctl("start monado.service", "alice")
+        machine.wait_for_unit("monado.service", "alice")
 
-      machine.succeed("su -- alice -c env XDG_RUNTIME_DIR=${runtimePath} openxr_runtime_list")
-    '';
-})
+        machine.succeed("su -- alice -c env XDG_RUNTIME_DIR=${runtimePath} openxr_runtime_list")
+      '';
+  }
+)
