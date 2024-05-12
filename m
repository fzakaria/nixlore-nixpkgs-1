From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overlay-based `/etc` build is failing when the system timezone is set
Date: Sun, 12 May 2024 17:47:27 +0000
Message-ID: <311125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311125
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
error: builder for '/nix/store/lkvz4rg9p91r1hl6c5vfhc82wc0572rs-etc-lowerdir.drv' failed with exit code 1;
       last 1 log lines:
       > cp: cannot stat '/etc/zoneinfo/Utc': No such file or directory
       For full logs, run 'nix log /nix/store/lkvz4rg9p91r1hl6c5vfhc82wc0572rs-etc-lowerdir.drv'.
```

Locale module is the only place in nixpkgs that mentions `direct-symlink` etc entry type: https://github.com/NixOS/nixpkgs/blob/6e42ddf7ba389e9774e307dfd3e3f6f7c14b27bc/nixos/modules/config/locale.nix#L89

`/etc` overlay generation code acknowledges the existence only of the `symlink` type (https://github.com/NixOS/nixpkgs/blob/062ca2a9370a27a35c524dc82d540e6e9824b652/nixos/modules/system/etc/etc.nix#L65).

### Steps To Reproduce

```nix
nixpkgs.lib.nixosSystem {
  system = "x86_64-linux";
  modules = [
    {
      fileSystems."/" = {
        device = "none";
        fsType = "tmpfs";
      };
      boot.loader.grub.enable = false;
      boot.initrd.systemd.enable = true;
      system.etc.overlay = {
        enable = true;
        mutable = true;
      };
      time.timeZone = "Utc";
    }
  ];
}
```

### Expected behavior

The provided system configuration builds.

### Notify maintainers

Mentioning @nikstur since they committed the `/etc` overlay code.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 23.11 (Tapir), 23.11.20240424.dd37924`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311125
