From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd: add support for soft-reboot
Date: Tue, 07 May 2024 18:54:39 +0000
Message-ID: <309911.patch.d200a0131586@nixpkgs.nixlore.dev>
In-Reply-To: <309911@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911/commits/d200a01315866995c91ca39373efc5b64b344bd0
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A "soft reboot" is similar to a regular reboot, except that it affects
> userspace only: the service manager shuts down any running services and other
> units, then optionally switches into a new root file system (mounted to
> /run/nextroot/), and then passes control to a systemd instance in the new file
> system which then starts the system up again. The kernel is not rebooted and
> neither is the hardware, firmware or boot loader. This provides a fast,
> lightweight mechanism to quickly reset or update userspace, without the latency
> that a full system reset involves. Moreover, open file descriptors may be
> passed across the soft reboot into the new system where they will be passed
> back to the originating services. This allows pinning resources across the
> reboot, thus minimizing grey-out time further.

not only can soft-reboot can be used as an alternative to kexec and reboot, but
it can also be used as an alternative to `nixos-rebuild switch` in many cases.

Unlike kexec and reboot, soft-reboot can keep certain resources around across the reboot.
For example, socket units can be configured to stay around such that reboots can happen
without dropping any connections. Furthermore file descriptors can be passed across
boots using FDSTORE to even keep existing connections intact.

Please see the man-page for more info: https://www.freedesktop.org/software/systemd/man/latest/systemd-soft-reboot.service.html#
---
 nixos/modules/system/boot/systemd.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 76a6751b0570..497d49402fc8 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -128,6 +128,8 @@ let
       "final.target"
       "kexec.target"
       "systemd-kexec.service"
+      "systemd-soft-reboot.service"
+      "soft-reboot.target"
     ] ++ lib.optional cfg.package.withUtmp "systemd-update-utmp.service" ++ [
 
       # Password entry.
@@ -696,6 +698,20 @@ in
         minsize = "1M";
       };
     };
+
+    # make sure /run/next-system isn't garbage collected before the next boot
+    systemd.tmpfiles.rules = [ "L+ /nix/var/nix/gcroots/next-system - - - - /run/next-system" ];
+
+    # if /run/next-system exists, activate it before  rebooting
+    systemd.services.systemd-soft-reboot-activate-next-system = {
+      wantedBy = [ "soft-reboot.target" ];
+      before = [ "systemd-soft-reboot.service" ];
+      unitConfig = {
+        DefaultDependencies = false;
+        ConditionPathExists = "/run/next-system/activate";
+      };
+      serviceConfig.ExecStart = "/run/next-system/activate";
+    };
   };
 
   # FIXME: Remove these eventually.
