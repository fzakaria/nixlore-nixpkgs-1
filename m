From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/obs-studio: add test
Date: Mon, 22 Jan 2024 13:34:58 +0000
Message-ID: <282903.patch.3ba67db3e230@nixpkgs.nixlore.dev>
In-Reply-To: <282903@nixpkgs.nixlore.dev>
References: <282903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282903/commits/3ba67db3e230d166fcdb044cb533f0d202c8e917
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix  |  1 +
 nixos/tests/obs-studio.nix | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/tests/obs-studio.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4b6696e4fdbf..ed8f697f28c9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -627,6 +627,7 @@ in {
   ntpd-rs = handleTest ./ntpd-rs.nix {};
   nzbget = handleTest ./nzbget.nix {};
   nzbhydra2 = handleTest ./nzbhydra2.nix {};
+  obs-studio = handleTest ./obs-studio.nix {};
   oh-my-zsh = handleTest ./oh-my-zsh.nix {};
   ombi = handleTest ./ombi.nix {};
   openarena = handleTest ./openarena.nix {};
diff --git a/nixos/tests/obs-studio.nix b/nixos/tests/obs-studio.nix
new file mode 100644
index 000000000000..8c22feab310f
--- /dev/null
+++ b/nixos/tests/obs-studio.nix
@@ -0,0 +1,24 @@
+import ./make-test-python.nix ({ ... }:
+
+{
+  name = "obs-studio";
+
+  nodes.machine = { pkgs, ... }: {
+    imports = [ ./common/x11.nix ./common/user-account.nix ];
+
+    programs.obs-studio = {
+      enable = true;
+      plugins = [
+        pkgs.obs-studio-plugins.wlrobs
+      ];
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_x()
+    machine.succeed("obs >&2 &")
+    machine.wait_for_window("OBS")
+    machine.sleep(1)
+    machine.screenshot("obs")
+  '';
+})
