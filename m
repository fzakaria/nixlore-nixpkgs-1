From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Node.js can become unkillable even with `kill -9` on Linux 6.1.113 or 6.6.57
Date: Wed, 13 Nov 2024 01:07:58 +0000
Message-ID: <355567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355567
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A Node.js program can get stuck after running for a while.

Only reproduceable on Linux kernel 6.1.113 or 6.6.57 (or later versions of 6.1 or 6.6).

### Steps To Reproduce

> [!WARNING]
> If you reproduce the bug, your computer cannot be shut down normally because the unkillable process prevents it.

In `configuration.nix`, set the kernel version to 6.1 or 6.6:
```nix
# boot.kernelPackages = pkgs.linuxPackages_6_1;
boot.kernelPackages = pkgs.linuxPackages_6_6;
```
Also, install the `node` package by adding it to either `users.users.xxx.packages` or `environment.systemPackages`.

Set the root nixpkgs to a rev no earlier than f142a76870a94e9917305f29b2311e0bf2a72a59 (if using Linux 6.6) or 0dffe83747699260fe128a8ccd3d58ed279acd59 (if using Linux 6.1) (they are the exact first bad commits that I found by bisecting nixpkgs). You can do this by running
```shell
sudo nix-channel --add https://github.com/NixOS/nixpkgs/archive/0dffe83747699260fe128a8ccd3d58ed279acd59.tar.gz nixos
sudo nixos-rebuild boot --upgrade
```
(or by simply upgrading to the latest nixos-24.05).

Reboot. Run `uname --kernel-release` and check that kernel version satisfies `6.1.113 <= version < 6.2 || 6.6.57 <= version < 6.7`.

Run the following command (the Node.js version is 20.15.1, but I think it should be reproduceable with any Node.js 20.x):
```shell
node --input-type=module <<'JAVASCRIPT'
import { readdir, readFile } from "fs/promises";
let i = 0;
setInterval(async () => {
  console.log(i++);
  (await readdir("/proc")).forEach(pid => +pid > 0 && readFile(`/proc/${pid}/cmdline`, "utf8"));
}, 5000)
JAVASCRIPT
```
Wait for a while until it outputs around 100 numbers or more.

Hit `Ctrl`+`C` to try to stop it. If it cannot be killed this way, you reproduce the bug. It is unkillable even with `kill -9` if you try that.

### Expected behavior
The process gets killed by `Ctrl`+`C`.

### Additional context

I first talked about this symptom in https://github.com/NixOS/nixpkgs/pull/351774#issuecomment-2442052855.

I thought this is an upstream bug of arRPC, so I opened OpenAsar/arrpc#120. There are some people commenting in that issue saying that they experience the same problem and that they all use NixOS. Therefore, I thought this may be a bug that only affects NixOS.

I tried to reproduce the bug on Arch Linux VM (installing the kernel via the package [linux-lts](https://archlinux.org/packages/core/x86_64/linux-lts/)), and it was not reproduced.

I then read the source code of arRPC and tried to find a short program that can reproduce this bug. The `node` command pasted above is the reproducing command that I found.

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.05 (Uakari), 24.05.6258.dba414932936`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355567
