From: "Alexander Foremny" <aforemny@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/xpra: add module test
Date: Wed, 10 Jan 2024 05:38:41 +0000
Message-ID: <279974.patch.20610e9c6c92@nixpkgs.nixlore.dev>
In-Reply-To: <279974@nixpkgs.nixlore.dev>
References: <279974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279974/commits/20610e9c6c9260b83069b2f0b41011833aaa8c99
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/xpra.nix      | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 nixos/tests/xpra.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 462df297e70f..ad6deb7a4335 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -949,6 +949,7 @@ in {
   xmonad = handleTest ./xmonad.nix {};
   xmonad-xdg-autostart = handleTest ./xmonad-xdg-autostart.nix {};
   xpadneo = handleTest ./xpadneo.nix {};
+  xpra = handleTest ./xpra.nix {};
   xrdp = handleTest ./xrdp.nix {};
   xscreensaver = handleTest ./xscreensaver.nix {};
   xss-lock = handleTest ./xss-lock.nix {};
diff --git a/nixos/tests/xpra.nix b/nixos/tests/xpra.nix
new file mode 100644
index 000000000000..45208413928a
--- /dev/null
+++ b/nixos/tests/xpra.nix
@@ -0,0 +1,16 @@
+import ./make-test-python.nix ({ pkgs, ...}: {
+  name = "xpra";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ aforemny ];
+  };
+
+  nodes.machine = { ... }: {
+    services.xserver.enable = true;
+    services.xserver.displayManager.xpra.enable = true;
+  };
+
+  testScript = { nodes, ... }: ''
+    machine.wait_for_unit("display-manager.service");
+    machine.succeed("xpra version :0");
+  '';
+})
