From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-enter not working from x86_64 nixos host to aarch64 nixos target
Date: Fri, 04 Oct 2024 20:02:13 +0000
Message-ID: <346504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346504
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have an x86 nixos host (with binfmt_misc enabled for aarch64-linux). I'm trying to `nixos-enter` an aarch64-linux target, but I get unusual errors.

### Steps To Reproduce

```
$ sudo nixos-enter --root /mnt/zfs-root
chroot: failed to run command ‘/nix/var/nix/profiles/system/activate’: No such file or directory
chroot: failed to run command ‘/nix/var/nix/profiles/system/sw/bin/bash’: No such file or directory
$ 
$ stat /mnt/zfs-root/nix/var/nix/profiles/system/sw/bin/bash
  File: /mnt/zfs-root/nix/var/nix/profiles/system/sw/bin/bash -> /nix/store/hfss2yv14awzjkfl66ic14wn7szf5spi-bash-interactive-5.2p32/bin/bash
  Size: 76              Blocks: 2          IO Block: 512    symbolic link
Device: 0,29    Inode: 5460876     Links: 1
Access: (0777/lrwxrwxrwx)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2024-10-04 09:45:41.792926563 -0600
Modify: 1969-12-31 17:00:01.000000000 -0700
Change: 2024-10-04 09:45:41.759924484 -0600
 Birth: 2024-10-04 09:45:36.952621225 -0600
$ file /mnt/zfs-root/nix/store/hfss2yv14awzjkfl66ic14wn7szf5spi-bash-interactive-5.2p32/bin/bash
/mnt/zfs-root/nix/store/hfss2yv14awzjkfl66ic14wn7szf5spi-bash-interactive-5.2p32/bin/bash: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/mvsq4z2g9l05vfwdkr9nihbxyxm
18nak-glibc-2.39-52/lib/ld-linux-aarch64.so.1, BuildID[sha1]=3353ca980616323a551d28323adff15867e309b3, for GNU/Linux 3.10.0, not stripped
```

### Expected behavior
A clear and concise description of what you expected to happen.

nixos-enter should enter the system.

### Additional context

Of note, this works from my Arch linux x86 host (also with binfmt_misc set up), so it really seems like it should work from NixOS too.

```
$ nix-info -m
warning: unknown experimental feature 'repl-flake'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: unknown experimental feature 'repl-flake'
 - version: `nix-env (Nix) 2.24.7`
warning: unknown experimental feature 'repl-flake'
 - channels(root): `""`
warning: unknown experimental feature 'repl-flake'
 - channels(n8henrie): `"nixpkgs-22.11"`
 - nixpkgs: `/home/n8henrie/.nix-defexpr/channels/nixpkgs`
$ 
$ sudo $(type -p nixos-enter) --root /mnt/zfs-root
[agenix] creating new generation in /run/agenix.d/1
[agenix] decrypting secrets...
decrypting '/nix/store/y1lxmi9szbhnc2zf6vpn31gpwarr3aaa-github_access_token.age' to '/run/agenix.d/1/github_access_token'...
decrypting '/nix/store/hig5pvi5rr0s28pg944pg176n58d0ham-gitlab_access_token.age' to '/run/agenix.d/1/gitlab_access_token'...
decrypting '/nix/store/x9fi4fsnhzpbjp9hr02w2y06h75a72mx-gitlab_ro_ssh_key.age' to '/run/agenix.d/1/gitlab_ro_ssh_key'...
decrypting '/nix/store/brq7hxx6imnv62rax60cdn0yfszr0c2x-healthchecks_io_secret_key.age' to '/run/agenix.d/1/healthchecks_io_secret_key'...
decrypting '/nix/store/k7qk1fc4npwxcm63d4sazxifnrf180hn-homeslice_hashed_password.age' to '/run/agenix.d/1/homeslice_hashed_password'...
decrypting '/nix/store/ycs8a64yn20062l9rswxi4q2qpha3jav-homeslice_wg0_privkey.age' to '/run/agenix.d/1/homeslice_wg0_privkey'...
decrypting '/nix/store/6zwgkw6dqij0jzn1yxzj8vshsp43sq2z-influxdb.age' to '/run/agenix.d/1/influxdb'...
decrypting '/nix/store/zkbw1r15bwbq1hwpfb1aqf1i894m26a3-mosquitto_hass_device_passwd.age' to '/run/agenix.d/1/mosquitto_hass_device_passwd'...
decrypting '/nix/store/vxdd916as4x7gl0pj0x902dpwamxvb1v-mosquitto_hass_passwd.age' to '/run/agenix.d/1/mosquitto_hass_passwd'...
decrypting '/nix/store/ghs0d9s75v4nf5nxz48zp1qr29vbyvki-mosquitto_n8henrie_passwd.age' to '/run/agenix.d/1/mosquitto_n8henrie_passwd'...
decrypting '/nix/store/akl7nddj4q2qa7cfm8zgpykvy2z7x0vn-msmtp.age' to '/run/agenix.d/1/msmtp'...
decrypting '/nix/store/rd73wmdwqhx6m32c2iblns4bvkhqbjc4-n8task_smtp.age' to '/run/agenix.d/1/n8task_smtp'...
decrypting '/nix/store/lj2d4zrampg7c07bd2k4qr9a8fbjnk38-noti-config.age' to '/run/agenix.d/1/noti-config'...
decrypting '/nix/store/px4mnfb0rwj0dnn8xc3gshjjqlxil114-pushover_api.age' to '/run/agenix.d/1/pushover_api'...
decrypting '/nix/store/ccy19pawnhsswv3fislhbvzsamrq7j6f-wireless_env.age' to '/run/agenix.d/1/wireless_env'...
[agenix] symlinking new secrets to /run/agenix (generation 1)...
[agenix] chowning...
setting up /etc...
# 
```

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.20240929.6fcc384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/x2qbrd60nz1y86ha15k7mkc2i1d7xb37-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346504
