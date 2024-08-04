From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brscan5's udev rule contains deprecated key "SYSFS"
Date: Sun, 04 Aug 2024 18:14:01 +0000
Message-ID: <332307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332307
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the `hardware.sane.brscan5` option, the udev rule supplied by the upstream contains the deprecated key "SYSFS".

This cause `systemd.udevd.service` to fail.
```log
Aug 04 19:57:29 carbon systemd-udevd[2092554]: /nix/store/dknjp9p11iwwjxqywhs8cpy9ss2gj0qs-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules:17 Invalid key 'SYSFS'.
```### Steps To Reproduce
Steps to reproduce the behavior:
First set
```nix
hardware.sane = {
  enable = true;
  brscan5.enable = true;
};
```
Then run
```bash
sudo systemd status systemd-udevd.service
```
### Expected behavior
`brscan5`'s udev rule shouldn't fail `systemd-udevd.service`.

### Additional context
I did a quick grep on the latest (brscan5-1.3.5-0.amd64.deb) upstream package, the offending "SYSFS" key is still present. Maybe we need to patch this ourselves for now ?

### Notify maintainers
@mattchrist

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.05 (Uakari), 24.05.20240730.cf05eea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.4`
 - nixpkgs: `/nix/store/z3vrsz16ypv60m2pp0gi7x7gpx40gfh1-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332307
