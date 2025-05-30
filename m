From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 257.5 -> 257.6
Date: Fri, 30 May 2025 09:24:24 +0000
Message-ID: <412147.c2921768911@nixpkgs.nixlore.dev>
In-Reply-To: <412147@nixpkgs.nixlore.dev>
References: <412147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412147#issuecomment-2921768911
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `systemd-journal-gateway`: broken on master: `systemd-journal-gatewayd[1042]: Option --trust= is not available.`
- [x] `systemd.tests.systemd-shutdown` successful on retry
- [ ] `installer-systemd-stage-1-bcachefsEncrypted` broken on master too, timing out on disk password:
  ```
  target # [  300.671920] systemd[1]: UUID\x3d78f8995f\x2d23c9\x2d45ca\x2d9544\x2df468023b3127.device: Job UUID\x3d78f8995f\x2d23c9\x2d45ca\x2d9544\x2df468023b3127.device/start timed out.
  target # [  300.674767] systemd[1]: Timed out waiting for device /UUID=78f8995f-23c9-45ca-9544-f468023b3127.
  target # [  300.676329] systemd[1]: Dependency failed for Unlock bcachefs for /.
  target # [  300.677661] systemd[1]: Dependency failed for /sysroot.
  target # [  300.678788] systemd[1]: Dependency failed for /sysroot/run.
  target # [  300.680150] systemd[1]: Dependency failed for Initrd File Systems.
  ```
- [x] `installer-systemd-stage-1-luksroot` succeeded on retry
- [x] `installer-systemd-stage-1-luksroot-format1` succeeded on retry
- [x] `installer-systemd-stage-1-luksroot-format2` succeeded on retry
- [ ]  `installer-systemd-stage-1-bcachefsSimple` times out on master too, same as encrypted bcachefs
- [x] `systemd-networkd` succeeded on retry
- [x] `systemd-networkd-vrf` succeeded on retry
- [ ] `systemd-initrd-vconsole`: stuck on `machine # Probing EDD (edd=off to disable)... ockPress Enter for system maintenance` on master too
- [ ] `systemd-repart-create-root` gets stuck on master too, fails with `systemd-fsck-root.service: Bound to unit dev-disk-by\x2dpartlabel-created\x2droot.device, but unit isn't active.`
- [x] `installer-systemd-stage-1-clevisBcachefs` succeeded on retry
- [x] `installer-systemd-stage-1-clevisLuks` succeeded on retry
- [ ] `installer-systemd-stage-1-clevisZfsParentDatasetFallback` times out on master too
- [ ] `systemd-repart-after-initrd` broken on master too

TLDR; **NO NEW FAILS**, only timeouts that came from running on an overloaded system yesterday or were flaky.
