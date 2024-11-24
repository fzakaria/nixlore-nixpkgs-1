From: "Flo" <max06.net@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add tests
Date: Sun, 24 Nov 2024 14:25:50 +0000
Message-ID: <358722.patch.dc8d92608d40@nixpkgs.nixlore.dev>
In-Reply-To: <358722@nixpkgs.nixlore.dev>
References: <358722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358722/commits/dc8d92608d407c7f80a3cba8d4195aa1a0b7c36c
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/boot.nix | 59 ++++++++++++++++++++++++--------------------
 1 file changed, 32 insertions(+), 27 deletions(-)

diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index b73f9593e491..3ec8d3e5a3cf 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -111,34 +111,39 @@ let
         pxe = ipxeBootDir;
       } // extraConfig);
     in
-      makeTest {
-        name = "boot-netboot-" + name;
-        nodes = { };
-        testScript = ''
-            machine = create_machine("${startCommand}")
-            machine.start()
-            machine.wait_for_unit("multi-user.target")
-            machine.shutdown()
-          '';
-      };
-in {
-    uefiCdrom = makeBootTest "uefi-cdrom" {
-      uefi = true;
-      cdrom = "${iso}/iso/${iso.isoName}";
-    };
-
-    uefiUsb = makeBootTest "uefi-usb" {
-      uefi = true;
-      usb = "${iso}/iso/${iso.isoName}";
-    };
-
-    uefiNetboot = makeNetbootTest "uefi" {
-      uefi = true;
-    };
-} // lib.optionalAttrs (pkgs.stdenv.hostPlatform.system == "x86_64-linux") {
-    biosCdrom = makeBootTest "bios-cdrom" {
-      cdrom = "${iso}/iso/${iso.isoName}";
+    makeTest {
+      name = "boot-netboot-" + name;
+      nodes = { };
+      testScript = ''
+        machine = create_machine("${startCommand}")
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+        machine.succeed("grep 'serial' /proc/cmdline")
+        machine.succeed("grep 'live.nixos.passwordHash' /proc/cmdline")
+        machine.succeed("grep '$6$jnwR50SkbLYEq/Vp$wmggwioAkfmwuYqd5hIfatZWS/bO6hewzNIwIrWcgdh7k/fhUzZT29Vil3ioMo94sdji/nipbzwEpxecLZw0d0' /etc/shadow")
+        machine.shutdown()
+      '';
     };
+in
+{
+  uefiCdrom = makeBootTest "uefi-cdrom" {
+    uefi = true;
+    cdrom = "${iso}/iso/${iso.isoName}";
+  };
+
+  uefiUsb = makeBootTest "uefi-usb" {
+    uefi = true;
+    usb = "${iso}/iso/${iso.isoName}";
+  };
+
+  uefiNetboot = makeNetbootTest "uefi" {
+    uefi = true;
+  };
+}
+// lib.optionalAttrs (pkgs.stdenv.hostPlatform.system == "x86_64-linux") {
+  biosCdrom = makeBootTest "bios-cdrom" {
+    cdrom = "${iso}/iso/${iso.isoName}";
+  };
 
     biosUsb = makeBootTest "bios-usb" {
       usb = "${iso}/iso/${iso.isoName}";
