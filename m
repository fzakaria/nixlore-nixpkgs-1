From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.yabar: drop
Date: Fri, 13 Jun 2025 10:36:11 +0000
Message-ID: <416416.patch.17144dbef91f@nixpkgs.nixlore.dev>
In-Reply-To: <416416@nixpkgs.nixlore.dev>
References: <416416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416416/commits/17144dbef91f0e80003fb327ff3eec656637a7a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9410c857bf17fbd4f0c57d985590df7851f4109b)
---
 nixos/tests/all-tests.nix |  1 -
 nixos/tests/yabar.nix     | 30 ------------------------------
 2 files changed, 31 deletions(-)
 delete mode 100644 nixos/tests/yabar.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e27dce1734ce..b5ac575ad25c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1484,7 +1484,6 @@ in
   xss-lock = runTest ./xss-lock.nix;
   xterm = runTest ./xterm.nix;
   xxh = runTest ./xxh.nix;
-  yabar = runTest ./yabar.nix;
   yarr = runTest ./yarr.nix;
   ydotool = handleTest ./ydotool.nix { };
   yggdrasil = runTest ./yggdrasil.nix;
diff --git a/nixos/tests/yabar.nix b/nixos/tests/yabar.nix
deleted file mode 100644
index 13a207f74829..000000000000
--- a/nixos/tests/yabar.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  name = "yabar";
-  meta.maintainers = [ ];
-
-  nodes.machine = {
-    imports = [
-      ./common/x11.nix
-      ./common/user-account.nix
-    ];
-
-    test-support.displayManager.auto.user = "bob";
-
-    programs.yabar.enable = true;
-    programs.yabar.bars = {
-      top.indicators.date.exec = "YABAR_DATE";
-    };
-  };
-
-  testScript = ''
-    machine.start()
-    machine.wait_for_x()
-
-    # confirm proper startup
-    machine.wait_for_unit("yabar.service", "bob")
-    machine.sleep(10)
-    machine.wait_for_unit("yabar.service", "bob")
-
-    machine.screenshot("top_bar")
-  '';
-}
