From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.kdenlive: init
Date: Mon, 01 Jul 2024 09:34:19 +0000
Message-ID: <323769.patch.9c796a7f063c@nixpkgs.nixlore.dev>
In-Reply-To: <323769@nixpkgs.nixlore.dev>
References: <323769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323769/commits/9c796a7f063ce72c6e20835566bab5a6451bfcd5
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/kdenlive.nix                   | 44 ++++++++++++++++++++++
 pkgs/applications/kde/kdenlive/default.nix |  3 ++
 3 files changed, 48 insertions(+)
 create mode 100644 nixos/tests/kdenlive.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 746b29fd2725..e26036d1f246 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -469,6 +469,7 @@ in {
   kavita = handleTest ./kavita.nix {};
   kbd-setfont-decompress = handleTest ./kbd-setfont-decompress.nix {};
   kbd-update-search-paths-patch = handleTest ./kbd-update-search-paths-patch.nix {};
+  kdenlive = handleTest ./kdenlive.nix {};
   kea = handleTest ./kea.nix {};
   keepalived = handleTest ./keepalived.nix {};
   keepassxc = handleTest ./keepassxc.nix {};
diff --git a/nixos/tests/kdenlive.nix b/nixos/tests/kdenlive.nix
new file mode 100644
index 000000000000..2c6cbac8d0e8
--- /dev/null
+++ b/nixos/tests/kdenlive.nix
@@ -0,0 +1,44 @@
+import ./make-test-python.nix ({ pkgs, ...} :
+
+{
+  name = "kdenlive";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ turion ];
+  };
+
+  nodes.machine = { ... }:
+
+  {
+    imports = [
+      ./common/x11.nix
+    ];
+
+    services.xserver.enable = true;
+    environment.systemPackages = with pkgs; [
+      kdenlive
+    ];
+  };
+
+  enableOCR = true;
+
+  testScript = { ... }: ''
+    start_all()
+    machine.wait_for_x()
+
+    # Start Kdenlive window
+    machine.execute("env XDG_RUNTIME_DIR=$PWD DISPLAY=:0.0 kdenlive >&2 &")
+
+    # Wait until Welcome Window has launched
+    machine.wait_for_window("Welcome to Kdenlive")
+
+    machine.screenshot("Kdenlive1")
+
+    # Press ok
+    machine.send_key("ret")
+
+    # Wait until Kdenlive main window has launched
+    machine.wait_for_window("Untitled")
+
+    machine.screenshot("Kdenlive2")
+  '';
+})
diff --git a/pkgs/applications/kde/kdenlive/default.nix b/pkgs/applications/kde/kdenlive/default.nix
index 85ccfb0f7408..63e698b28a78 100644
--- a/pkgs/applications/kde/kdenlive/default.nix
+++ b/pkgs/applications/kde/kdenlive/default.nix
@@ -34,6 +34,7 @@
 , kpurpose
 , kdeclarative
 , wrapGAppsHook3
+, nixosTests
 }:
 
 let
@@ -110,6 +111,8 @@ mkDerivation {
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  passthru.tests = nixosTests.kdenlive;
+
   meta = {
     homepage = "https://apps.kde.org/kdenlive/";
     description = "Video editor";
