From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcmciaUtils: Fix udev rule path
Date: Sun, 05 Jan 2025 04:57:49 +0000
Message-ID: <371061.patch.8e55ea2332a4@nixpkgs.nixlore.dev>
In-Reply-To: <371061@nixpkgs.nixlore.dev>
References: <371061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371061/commits/8e55ea2332a4cd84c76535371d05f5cbbafa2232
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pcmciaUtils udev rules failed to apply, as some paths were not
replaced correctly. For example, the following udev line is in the
source package:

SUBSYSTEM=="pcmcia", ENV{MODALIAS}=="?*", \
		RUN+="__UDEVHELPERDIR__/pcmcia-check-broken-cis"

The Makefile by default replaces the `__UDEVHELPERDIR__` with
`${prefix}/lib/udev`, which is the wrong place on NixOS. To quickly set
the correct path, just replace this placeholder string directly. With
this patch, the udev rules can be applied, as it is done with
`hardware.pcmcia.enable`. The files are referenced correctly and pcmcia
works fine on real hardware.

(cherry picked from commit 39e440ab5344e0f876ee4d7bcd08002a691362b3)
---
 pkgs/by-name/pc/pcmciaUtils/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pc/pcmciaUtils/package.nix b/pkgs/by-name/pc/pcmciaUtils/package.nix
index 5ae0c4d24ab0..d6707a89d39e 100644
--- a/pkgs/by-name/pc/pcmciaUtils/package.nix
+++ b/pkgs/by-name/pc/pcmciaUtils/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
       sed -i "
         s,/sbin/modprobe,${kmod}&,;
         s,/lib/udev/,$out/sbin/,;
+        s,__UDEVHELPERDIR__/,$out/lib/udev/,;
       " udev/* # fix-color */
       sed -i "
         s,/lib/firmware,$out&,;
