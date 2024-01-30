From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/systemd-boot: Test SMM support
Date: Tue, 30 Jan 2024 06:01:13 +0000
Message-ID: <284925.patch.e4bfdfe75a8e@nixpkgs.nixlore.dev>
In-Reply-To: <284925@nixpkgs.nixlore.dev>
References: <284925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284925/commits/e4bfdfe75a8ec949c7f9c462681908dcb0b18a16
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-boot.nix | 45 ++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index c0b37a230df0..7de42a3a21c9 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -111,6 +111,51 @@ in
     '';
   };
 
+  smm = makeTest {
+    name = "systemd-boot";
+    meta.maintainers = with pkgs.lib.maintainers; [ raitobezarius baloo ];
+
+    nodes.machine = { pkgs, lib, ... }: {
+      imports = [ common ];
+      specialisation.something.configuration = {
+        environment.etc."something".text = "foobar";
+      };
+
+      virtualisation.efi.systemManagementModeEnforcement = true;
+    };
+
+    testScript = ''
+      machine.start(allow_reboot = True)
+      machine.wait_for_unit("multi-user.target")
+
+      machine.succeed("test -e /boot/loader/entries/nixos-generation-1.conf")
+
+      # Ensure we actually booted using systemd-boot
+      # Magic number is the vendor UUID used by systemd-boot.
+      machine.succeed(
+          "test -e /sys/firmware/efi/efivars/LoaderEntrySelected-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"
+      )
+
+      machine.succeed("test ! -e /etc/something")
+      machine.succeed("bootctl set-oneshot nixos-generation-1-specialisation-something.conf")
+
+      # Give a second for systemd to set it all up
+      import time
+      time.sleep(1)
+
+      # Systemd asked systemd-boot to boot in the specialisation next boot
+      machine.succeed("test -e /sys/firmware/efi/efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f")
+
+      machine.reboot()
+      machine.wait_for_unit("multi-user.target")
+
+      machine.succeed("grep foobar /etc/something")
+
+      # This was a one-shot boot
+      machine.succeed("test ! -e /sys/firmware/efi/efivars/LoaderEntryOneShot-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f")
+    '';
+  };
+
   memtest86 = makeTest {
     name = "systemd-boot-memtest86";
     meta.maintainers = with pkgs.lib.maintainers; [ Enzime julienmalka ];
