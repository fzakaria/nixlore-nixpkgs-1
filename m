From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemctl status reports system running "since" unix epochish (55 years ago)
Date: Mon, 31 Mar 2025 11:50:08 +0000
Message-ID: <394889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394889
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### systemd version the issue has been seen with

257.3

### Used distribution

NixOS

### Linux kernel version used

6.12.20

### CPU architectures issue was seen on

aarch64

### Component

systemctl

### Expected behaviour you didn't see

The `Since` time to show something resembling the system boot time. Or nothing at all.

### Unexpected behaviour you saw

`Since` time suggests that systemd "started" 55 years ago.

### Steps to reproduce the problem

First and foremost this requires a system that does not keep RTC clock while shut down, I guess? In my case its your run-of-the-mill ARM SBC board – Rock Pi E.

### Additional program output to the terminal or log subsystem illustrating the issue
```sh
$ systemctl status
● myhostname
    State: degraded
    Units: 268 loaded (incl. loaded aliases)
     Jobs: 0 queued
   Failed: 1 units
    Since: Thu 1970-01-01 03:00:13 MSK; 55 years 2 months ago
  systemd: 257.3
...
```
The 2-stage boot process within NixOS uses two systemd instances during a boot. The first stage sets up the usual nix environment and whatnot before it spawns the "final" full systemd.

Interestingly in dmesg I see the following logs
```
$ dmesg
[   11.394246] stage-2-init: setting up /etc...
[   12.742937] usb 1-1: USB disconnect, device number 4
[   13.089790] usb 1-1: new high-speed USB device number 5 using xhci-hcd
[   13.228861] usb-storage 1-1:1.0: USB Mass Storage device detected
[   13.231294] scsi host0: usb-storage 1-1:1.0
[   13.324636] systemd[1]: System time advanced to timestamp on /var/lib/systemd/timesync/clock: Sun 2025-03-30 19:36:52 EEST
[   13.620037] systemd[1]: systemd 257.3 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
[   13.623268] systemd[1]: Detected architecture arm64.
[   13.641578] systemd[1]: Hostname set to <myhostname>.
...
```
which suggests that even before stage2 systemd launches (or as part of it launching itself) the time is set to "something" that isn't 55 years ago from a backup on the file system, and yet systemd still picks up 13 seconds past epoch somehow.

In my case the accurate time will only become available well into system's runtime, when it obtains a network connection and syncs the time.

---

This is reproducible both `boot.initrd.systemd.enable = true;` and `false`, although when `true` I see `Since: Thu 2024-12-19 23:28:02 EET; 3 months 10 days ago` instead of the unix epoch.

cc @arianvp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394889
