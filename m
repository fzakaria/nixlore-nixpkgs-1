From: "danieru-desu" <danieru-desu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: messages about fd8 and fd9 leaking during stage 1
Date: Sun, 15 Sep 2024 14:33:55 +0000
Message-ID: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082
X-GitHub-Login: danieru-desu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
during stage 1, after "starting device mapper and lvm", i get these messages alternating for a few seconds:
```console
File descriptor 8 (/dev/console) leaked on lvm invocation. Parent PID 1: /nix/store/[hash]-extra-utils/bin/ash
File descriptor 9 (/dev/console) leaked on lvm invocation. Parent PID 1: /nix/store/[hash]-extra-utils/bin/ash
```
before finally getting presented with passphrase prompt for my zfs root device.

### Steps To Reproduce
1. checkout nixos-unstable to 4f807e
2. use [my config](https://gitlab.com/Night_H4nter/nixos/-/blob/dev/hosts/nhdpc/default.nix?ref_type=heads)?
3. rebuild
4. reboot

### Expected behavior
normal boot process without fd leak messages

### Screenshots
can't make screenshots obviously, so hopefully this is sort of readable

  screen photos
![image](https://github.com/user-attachments/assets/4be992c2-07e6-4675-88a7-0041ffeac2ff)
![image](https://github.com/user-attachments/assets/a9813b49-f1f2-4f12-a858-f10998b075a0)

### Additional context
presumably, this happens at [this](https://github.com/NixOS/nixpkgs/blob/9299cdf978e15f448cf82667b0ffdd480b44ee48/nixos/modules/system/boot/stage-1-init.sh#L109) line in stage 1, due to updates of lvm2 3 weeks ago

to be clear, i don't use lvm, so it doesn't prevent system boot in my particular case. it's just a minor annoyance and a delay

### Notify maintainers
@ajs124 @7c6f434c @Conni2461

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9, NixOS, 24.11 (Vicuna), 24.11.20240911.4f807e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/2pw5bsq1r80lcvvh2wp89m142nln1zpl-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342082
