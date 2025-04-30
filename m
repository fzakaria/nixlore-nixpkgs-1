From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests: simple zoom-us test to verify the module
Date: Wed, 30 Apr 2025 14:13:07 +0000
Message-ID: <403064.patch.3d01f3bfe8ec@nixpkgs.nixlore.dev>
In-Reply-To: <403064@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064/commits/3d01f3bfe8ec447839ed4f5799371d3c05dd281c
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/zoom-us.nix             | 18 ++++++++++++++++++
 pkgs/by-name/zo/zoom-us/package.nix |  2 ++
 3 files changed, 21 insertions(+)
 create mode 100644 nixos/tests/zoom-us.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 03a736fdd7dc..3be71541b4ed 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1503,6 +1503,7 @@ in
   zipline = runTest ./zipline.nix;
   zoneminder = runTest ./zoneminder.nix;
   zookeeper = runTest ./zookeeper.nix;
+  zoom-us = runTest ./zoom-us.nix;
   zram-generator = runTest ./zram-generator.nix;
   zrepl = runTest ./zrepl.nix;
   zsh-history = runTest ./zsh-history.nix;
diff --git a/nixos/tests/zoom-us.nix b/nixos/tests/zoom-us.nix
new file mode 100644
index 000000000000..bc9961cf5a86
--- /dev/null
+++ b/nixos/tests/zoom-us.nix
@@ -0,0 +1,18 @@
+{ hostPkgs, lib, ... }:
+{
+  name = "zoom-us";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [ ./common/x11.nix ];
+      programs.zoom-us.enable = true;
+    };
+
+  testScript = ''
+    machine.succeed("which zoom")  # fail early if this is missing
+    machine.wait_for_x()
+    machine.execute("zoom >&2 &")
+    machine.wait_for_window("Zoom Workplace")
+  '';
+}
diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index d47a3d1e6e7b..ced4d0aab432 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -6,6 +6,7 @@
   xar,
   cpio,
   callPackage,
+  nixosTests,
   buildFHSEnv,
 
   # Support pulseaudio by default
@@ -141,6 +142,7 @@ let
 
     passthru.updateScript = ./update.sh;
     passthru.tests.startwindow = callPackage ./test.nix { };
+    passthru.tests.nixos-module = nixosTests.zoom-us;
 
     meta = {
       homepage = "https://zoom.us/";
