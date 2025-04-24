From: "anuragcanva" <anuragcanva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: chromium print preview crashes with ERROR:process_memory_range.cc(75)] read out of range
Date: Thu, 24 Apr 2025 05:28:02 +0000
Message-ID: <401326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401326
X-GitHub-Login: anuragcanva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

From Chromium version 130 onwards, the `printToPdf` functionality randomly crashes. The only major clue I have found is the presence of images on the webpage.
The error that we see in the logs
```
[0417/150057.007046:ERROR:process_memory_range.cc(75)] read out of range
[0417/150057.008325:ERROR:file_io_posix.cc(145)] open /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq: No such file or directory (2)
[0417/150057.008365:ERROR:file_io_posix.cc(145)] open /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq: No such file or directory (2)
```
The same has been reported in the [chromium bug](https://issues.chromium.org/issues/407420302) but for Fedora provided chromium binary. Chromium team has declined to investigate this because it doesn't affect google provided chromium binary.

A simple test would be to open yahoo.com and press Ctrl + P and see that the print preview doesn't load.

Initially I thought it might get fixed by doing what this patch did https://github.com/NixOS/nixpkgs/commit/d23b8aefb96be92fadfca71a076b5a0e35014c36 but tinkering with the corresponding chromium flag i.e. `--no-decommit-pooled-pages`/`--decommit-pooled-pages` didn't help either.

### Steps to reproduce

1. Install any chromium version starting 130
2. launch chromium
3. open yahoo.com
4. press ctrl + p

### Expected behaviour

print preview should render

### Screenshots

https://github.com/user-attachments/assets/65e00045-68d4-4cf2-bab3-71994b6278ed

### Relevant log output
```console
[0417/150057.007046:ERROR:process_memory_range.cc(75)] read out of range
[0417/150057.008325:ERROR:file_io_posix.cc(145)] open /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq: No such file or directory (2)
[0417/150057.008365:ERROR:file_io_posix.cc(145)] open /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq: No such file or directory (2)
```
### Additional context

If do the same with the official (google provided) linux binary, chromium works flawlessly.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-1027-aws, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `"nixpkgs-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@networkException @emilylange

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401326
