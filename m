From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xterm: set luit path
Date: Sat, 12 Dec 2026 02:43:27 +0000
Message-ID: <601138.patch.6c2f07f62d65@nixpkgs.nixlore.dev>
In-Reply-To: <601138@nixpkgs.nixlore.dev>
References: <601138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601138/commits/6c2f07f62d65da9b4098bd61f7e81e473e3aa8d6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212024327.ZhWzcW71GIIL0f0Q0mGbxK2dYFJxzmzgEyV7An3oM6I@z>

With strictDeps, configure cannot find luit in buildInputs and falls
back to /usr/bin/luit. This breaks charset conversion.

Assisted-by: Codex, GPT-6.3-Astra high
---
 nixos/tests/xterm.nix             | 28 ++++++++++++++++++++++------
 pkgs/by-name/xt/xterm/package.nix |  4 +++-
 2 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/xterm.nix b/nixos/tests/xterm.nix
index 753f37022322..c59c6e010a75 100644
--- a/nixos/tests/xterm.nix
+++ b/nixos/tests/xterm.nix
@@ -5,15 +5,31 @@
   nodes.machine = {
     imports = [ ./common/x11.nix ];
     services.xserver.desktopManager.xterm.enable = false;
+    environment.systemPackages = [ pkgs.xclip ];
   };
 
   testScript = ''
     machine.wait_for_x()
-    machine.succeed("DISPLAY=:0 xterm -title testterm -class testterm -fullscreen >&2 &")
-    machine.sleep(2)
-    machine.send_chars("echo $XTERM_VERSION >> /tmp/xterm_version\n")
-    machine.wait_for_file("/tmp/xterm_version")
-    assert "${pkgs.xterm.version}" in machine.succeed("cat /tmp/xterm_version")
-    machine.screenshot("window")
+
+    with subtest("Paste UTF-8 text into an ISO-8859-5 application"):
+        machine.succeed(
+            "DISPLAY=:0 xterm -en ISO-8859-5 "
+            "-e sh -c 'head -n 1 > /tmp/paste' >&2 &"
+        )
+        machine.wait_for_file("/tmp/paste")
+        machine.succeed("echo Ў | DISPLAY=:0 xclip >&2")
+        machine.send_key("shift-insert")
+        machine.wait_until_succeeds("test -s /tmp/paste")
+
+        pasted = machine.succeed("od -An -tx1 /tmp/paste").strip()
+        t.assertEqual(pasted, "Ў\n".encode("iso8859-5").hex(" "))
+
+    with subtest("Check XTERM_VERSION in the shell"):
+        machine.succeed("DISPLAY=:0 xterm -title testterm -class testterm -fullscreen >&2 &")
+        machine.sleep(2)
+        machine.send_chars("echo $XTERM_VERSION >> /tmp/xterm_version\n")
+        machine.wait_for_file("/tmp/xterm_version")
+        assert "${pkgs.xterm.version}" in machine.succeed("cat /tmp/xterm_version")
+        machine.screenshot("window")
   '';
 }
diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 09a33cd070bd..e055ff47aa37 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
     freetype
     libxft
-    luit
   ];
 
   configureFlags = [
@@ -74,6 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional enableDecLocator "--enable-dec-locator";
 
   env = {
+    # Configure embeds the path to the host's locale converter.
+    LUIT = lib.getExe luit;
+
     # Work around broken "plink.sh".
     NIX_LDFLAGS = "-lXmu -lXt -lICE -lX11 -lfontconfig";
   }
