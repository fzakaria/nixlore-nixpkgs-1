From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/shutdown: Create /run/initramfs with mode 0700
Date: Sun, 13 Apr 2025 15:58:24 +0000
Message-ID: <398397.patch.1cd8c7fcfe29@nixpkgs.nixlore.dev>
In-Reply-To: <398397@nixpkgs.nixlore.dev>
References: <398397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398397/commits/1cd8c7fcfe299bea33c7d1395b1c59d6bb444087
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/shutdown.nix | 1 +
 nixos/tests/systemd-shutdown.nix               | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/shutdown.nix b/nixos/modules/system/boot/systemd/shutdown.nix
index 1e8b8c6f863c..242b47cc40b1 100644
--- a/nixos/modules/system/boot/systemd/shutdown.nix
+++ b/nixos/modules/system/boot/systemd/shutdown.nix
@@ -52,6 +52,7 @@ in
         what = "tmpfs";
         where = "/run/initramfs";
         type = "tmpfs";
+        options = "mode=0700";
       }
     ];
 
diff --git a/nixos/tests/systemd-shutdown.nix b/nixos/tests/systemd-shutdown.nix
index 1f072086bdd1..3010f9efd6c9 100644
--- a/nixos/tests/systemd-shutdown.nix
+++ b/nixos/tests/systemd-shutdown.nix
@@ -23,6 +23,8 @@ import ./make-test-python.nix (
     };
 
     testScript = ''
+      # Check that 'generate-shutdown-ramfs.service' is started
+      # automatically and that 'systemd-shutdown' runs our script.
       machine.wait_for_unit("multi-user.target")
       # .shutdown() would wait for the machine to power off
       machine.succeed("systemctl poweroff")
@@ -31,6 +33,12 @@ import ./make-test-python.nix (
       machine.wait_for_console_text("${msg}")
       # Don't try to sync filesystems
       machine.wait_for_shutdown()
+
+      # In a separate boot, start 'generate-shutdown-ramfs.service'
+      # manually in order to check the permissions on '/run/initramfs'.
+      machine.systemctl("start generate-shutdown-ramfs.service")
+      stat = machine.succeed("stat --printf=%a:%u:%g /run/initramfs")
+      assert stat == "700:0:0", f"Improper permissions on /run/initramfs: {stat}"
     '';
   }
 )
