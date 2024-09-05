From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Christ?= <frederic.christ@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/testing: Fix tty output
Date: Thu, 05 Sep 2024 07:46:26 +0000
Message-ID: <339730.patch.6aba98aefdc3@nixpkgs.nixlore.dev>
In-Reply-To: <339730@nixpkgs.nixlore.dev>
References: <339730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339730/commits/6aba98aefdc3c6aa22913a042f7519447a684372
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this contribution, the Kernel's frame buffer output
boot log wasn't visible on the graphical console.

Now, we can also test applications with graphical output that run
during the boot process.
---
 nixos/modules/testing/test-instrumentation.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 00b6b28eb653..0f551dcbd63b 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -162,6 +162,7 @@ in
 
     boot.kernelParams = [
       "console=${qemu-common.qemuSerialDevice}"
+      "console=tty0"
       # Panic if an error occurs in stage 1 (rather than waiting for
       # user intervention).
       "panic=1" "boot.panic_on_fail"
@@ -180,6 +181,7 @@ in
     services.journald.extraConfig =
       ''
         ForwardToConsole=yes
+        TTYPath=/dev/${qemu-common.qemuSerialDevice}
         MaxLevelConsole=debug
       '';
 
