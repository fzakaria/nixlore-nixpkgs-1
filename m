From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] audio-plugins: Add tests
Date: Thu, 26 Oct 2023 11:46:34 +0000
Message-ID: <263571.patch.47cc28755e64@nixpkgs.nixlore.dev>
In-Reply-To: <263571@nixpkgs.nixlore.dev>
References: <263571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263571/commits/47cc28755e645de6cf3f37b0c425fd06a20cc322
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix     |  1 +
 nixos/tests/audio-plugins.nix | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 nixos/tests/audio-plugins.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3531930d863a..fe89ffbad128 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -119,6 +119,7 @@ in {
   atd = handleTest ./atd.nix {};
   atop = handleTest ./atop.nix {};
   atuin = handleTest ./atuin.nix {};
+  audio-plugins = handleTest ./audio-plugins.nix {};
   audiobookshelf = handleTest ./audiobookshelf.nix {};
   auth-mysql = handleTest ./auth-mysql.nix {};
   authelia = handleTest ./authelia.nix {};
diff --git a/nixos/tests/audio-plugins.nix b/nixos/tests/audio-plugins.nix
new file mode 100644
index 000000000000..7edb39738c01
--- /dev/null
+++ b/nixos/tests/audio-plugins.nix
@@ -0,0 +1,22 @@
+import ./make-test-python.nix ({ lib, ... }:
+{
+  name = "audio-plugins";
+
+  nodes.machine = { config, pkgs, ... }: with pkgs; {
+    environment.systemPackages = [ ladspa-sdk lilv ];
+    services.audio-plugins.ladspa-plugins = [
+      rnnoise-plugin
+      ladspa-sdk
+    ];
+    services.audio-plugins.lv2-plugins = [
+      rnnoise-plugin
+      swh_lv2
+    ];
+  };
+
+  testScript = ''
+    machine.succeed("listplugins | grep 'Noise Suppressor for Voice (Mono)'")
+    machine.succeed("listplugins | grep 'Simple Delay Line (1043/delay_5s)'")
+    machine.succeed("[ $(lv2ls | wc -l) -ne 0 ]")
+  '';
+})
