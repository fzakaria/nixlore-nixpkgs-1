From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/agorakit: init test
Date: Sat, 28 Sep 2024 04:20:34 +0000
Message-ID: <345014.patch.304f3e8394c3@nixpkgs.nixlore.dev>
In-Reply-To: <345014@nixpkgs.nixlore.dev>
References: <345014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345014/commits/304f3e8394c3d204ac7369345cd2f1f2e6fd14f3
X-GitHub-Login: Sh0g0-1758
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/web-apps/agorakit.nix | 43 +++++++++++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 nixos/tests/web-apps/agorakit.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ee63fbd9371f..738d06e2ea11 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -111,6 +111,7 @@ in {
   aesmd = runTestOn ["x86_64-linux"] ./aesmd.nix;
   agate = runTest ./web-servers/agate.nix;
   agda = handleTest ./agda.nix {};
+  agorakit = runTest ./web-apps/agorakit.nix;
   airsonic = handleTest ./airsonic.nix {};
   akkoma = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./akkoma.nix {};
   akkoma-confined = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./akkoma.nix { confined = true; };
diff --git a/nixos/tests/web-apps/agorakit.nix b/nixos/tests/web-apps/agorakit.nix
new file mode 100644
index 000000000000..e0dd0d139842
--- /dev/null
+++ b/nixos/tests/web-apps/agorakit.nix
@@ -0,0 +1,43 @@
+{ pkgs, ... }:
+{
+  name = "agorakit";
+
+  meta.maintainers = with pkgs.lib.maintainers; [ julienmalka ];
+
+  nodes = {
+    agorakit =
+      { ... }:
+      {
+        services.agorakit = {
+          enable = true;
+          appKeyFile = toString (
+            pkgs.writeText "agorakit-app-key" "uTqGUN5GUmUrh/zSAYmhyzRk62pnpXICyXv9eeITI8k="
+          );
+          hostName = "localhost";
+          database.createLocally = true;
+          mail = {
+            driver = "smtp";
+            encryption = "tls";
+            host = "localhost";
+            port = 1025;
+            fromName = "Agorakit";
+            from = "agorakit@localhost";
+            user = "agorakit@localhost";
+            passwordFile = toString (pkgs.writeText "agorakit-mail-pass" "a-secure-mail-password");
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    agorakit.wait_for_unit("nginx.service")
+    agorakit.wait_for_unit("agorakit-setup.service")
+
+    # Login page should now contain the configured site name
+
+    agorakit.succeed("curl http://localhost/login | grep Agorakit")
+
+  '';
+}
