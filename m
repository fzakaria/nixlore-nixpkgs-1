From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make-initrd-ng: Undefined dependencies libc.6.so
Date: Fri, 19 Jan 2024 21:21:36 +0000
Message-ID: <282145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282145
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
~~I'm seeing some really odd behavior as of nixos 9eb24edd6 where gnome hangs and the video goes black~~ This is a read herring. In looking at `journalctl -b` from the console I can see the following at shutdown
```
Jan 19 15:44:35 nixos make-initrd-ng[2005]: /etc/initrd-release -> /nix/store/7qdhkijmhj6dcgjn6plxk9lqzzszqaji-etc-os-release
Jan 19 15:44:35 nixos make-initrd-ng[2005]: /etc/os-release -> /nix/store/7qdhkijmhj6dcgjn6plxk9lqzzszqaji-etc-os-release
Jan 19 15:44:35 nixos make-initrd-ng[2005]: /shutdown -> /nix/store/vfmf8qh892jfl107hih0yfnic00byjgj-systemd-254.6/lib/systemd/systemd-shutdown
Jan 19 15:44:35 nixos make-initrd-ng[2005]: Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/p3jshbwxiwifm1py0yq544fmdyy98j8a-glibc-2.38-27/lib/libdl.so.2"
Jan 19 15:44:35 nixos systemd[1]: Stopped DHCP Client.
Jan 19 15:44:35 nixos (sd-pam)[1846]: pam_unix(systemd-user:session): session closed for user jkolb
Jan 19 15:44:35 nixos systemd[1]: dhcpcd.service: Consumed 247ms CPU time, received 2.3K IP traffic, sent 224B IP traffic.
Jan 19 15:44:35 nixos systemd[1]: polkit.service: Deactivated successfully.
Jan 19 15:44:35 nixos make-initrd-ng[2005]: Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/p3jshbwxiwifm1py0yq544fmdyy98j8a-glibc-2.38-27/lib/libc.so.6"
Jan 19 15:44:35 nixos systemd[1]: Stopped Authorization Manager.
Jan 19 15:44:35 nixos systemd[1]: user@1000.service: Deactivated successfully.
Jan 19 15:44:35 nixos systemd[1]: Stopped User Manager for UID 1000.
Jan 19 15:44:35 nixos systemd-logind[862]: Session c2 logged out. Waiting for processes to exit.
Jan 19 15:44:35 nixos make-initrd-ng[2005]: Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/p3jshbwxiwifm1py0yq544fmdyy98j8a-glibc-2.38-27/lib/libm.so.6"
Jan 19 15:44:35 nixos make-initrd-ng[2005]: Warning: Couldn't satisfy dependency ld-linux-x86-64.so.2 for "/nix/store/p3jshbwxiwifm1py0yq544fmdyy98j8a-glibc-2.38-27/lib/libm.so.6"
Jan 19 15:44:35 nixos systemd[1]: Stopping User Runtime Directory /run/user/1000...
Jan 19 15:44:35 nixos make-initrd-ng[2005]: Warning: Couldn't satisfy dependency libc.so.6 for "/nix/store/p3jshbwxiwifm1py0yq544fmdyy98j8a-glibc-2.38-27/lib/libpthread.so.0"
```
### Notify maintainers

@Trundle
@K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 24.05 (Uakari), 24.05.20240117.842d9d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixos"`
 - channels(jkolb): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282145
