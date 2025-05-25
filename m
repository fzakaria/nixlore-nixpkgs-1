From: "jaoreir" <jaoreir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwig-studio: segfaults on launch
Date: Sun, 25 May 2025 13:47:59 +0000
Message-ID: <410805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410805
X-GitHub-Login: jaoreir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`bitwig-studio` segfaults on launch for nixos 25.05 and 24.11.
Running it will result in the splash screen appearing for a few seconds, and then the program closes.
In the logs it will say it has segfaulted.

### Steps to reproduce

I'm using flakes to configure nixos and home manager.
The behavior is the same on my main desktop with nvidia 3080, as well as a laptop with intel integrated graphics.

These are some configurations I've tried: 
- nixos 24.11, bitwig in nixos config -> works fine
- nixos 24.11, bitwig in home manager -> segfaults
- nixos 25.05, bitwig in nixos config -> segfaults
- nixos 25.05, bitwig in home manager -> segfaults

24.11 is commit 2baa12ff69913392faf0ace833bc54bba297ea95
25.05 is commit 55d1f923c480dadce40f5231feb472e81b0bab48

### Expected behaviour

Not segfaulting and launching normally

### Screenshots

_No response_

### Relevant log output

```console
When bitwig crashes it will look like it exited gracefully

❯ bitwig-studio
Creating temporary directory
Temporary directory: /tmp/tmp.aRjBTQ2rZN
Copying default Vamp Plugin settings
Changing permissions to be writable
Starting Bitwig Studio in Bubblewrap Environment
[2025-5-25 23:39:24.228 info] About to start the following process:  /nix/store/895nqb1zfpc4g0qn3v8b0jgf1sjs11zr-bitwig-studio-unwrapped-5.3.5/libexec/bin/show-splash-gtk /nix/store/895nqb1zfpc4g0qn3v8b0jgf1sjs11zr-bitwig-studio-unwrapped-5.3.5/libexec/resources/splash-bitwig-studio.png
[2025-5-25 23:39:24.228 info] Child process launched with PID 60334
[2025-5-25 23:39:24.228 info] Backing up log file "/home/jaoreir/.BitwigStudio/log/BitwigStudio.log" to "/home/jaoreir/.BitwigStudio/log/BitwigStudio-previous-run.log"
[2025-5-25 23:39:24.229 info] About to start the following process:  /nix/store/895nqb1zfpc4g0qn3v8b0jgf1sjs11zr-bitwig-studio-unwrapped-5.3.5/libexec/bin/BitwigStudio -cp /nix/store/895nqb1zfpc4g0qn3v8b0jgf1sjs11zr-bitwig-studio-unwrapped-5.3.5/libexec/bin/bitwig.jar:/nix/store/895nqb1zfpc4g0qn3v8b0jgf1sjs11zr-bitwig-studio-unwrapped-5.3.5/libexec/lib/cp:/nix/store/895nqb1zfpc4g0qn3v8b0jgf1sjs11zr-bitwig-studio-unwrapped-5.3.5/libexec/bin/libs.jar -Dorg.sqlite.lib.path=/nix/store/895nqb1zfpc4g0qn3v8b0jgf1sjs11zr-bitwig-studio-unwrapped-5.3.5/libexec/lib/bitwig-studio -XX:+UseZGC -XX:+ZGenerational -Xms300m -Xmx3g -Djava.io.tmpdir=/tmp/bitwig-jaoreir -DinstallationRoot=/nix/store/895nqb1zfpc4g0qn3v8b0jgf1sjs11zr-bitwig-studio-unwrapped-5.3.5/libexec -DsplashPid=60334 -Djava.awt.headless=true -XX:ErrorFile=/home/jaoreir/.BitwigStudio/bitwig-studio-jvm-crash.log com.bitwig.flt.app.BitwigStudioMain
[2025-5-25 23:39:24.229 info] Redirecting stdout to /home/jaoreir/.BitwigStudio/log/BitwigStudio.log
[2025-5-25 23:39:24.229 info] Redirecting stderr to /home/jaoreir/.BitwigStudio/log/BitwigStudio.log
[2025-5-25 23:39:24.229 info] Child process launched with PID 60335
Bitwig exited, removing temporary directory

However its logs will say it segfaulted.
Crash log on an NVIDIA desktop (~/.BitwigStudio/log/BitwigStudio.log)

#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007f34d9b79b23, pid=126998, tid=127349
#
# JRE version: OpenJDK Runtime Environment (21.0.6+7) (build 21.0.6+7-Ubuntu-122.04.1)
# Java VM: OpenJDK 64-Bit Server VM (21.0.6+7-Ubuntu-122.04.1, mixed mode, tiered, compressed class ptrs, z gc, linux-amd64)
# Problematic frame:
# C  [libnvidia-glcore.so.570.144+0xd79b23]
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/gsman0cwlms2l679bla5vgmf21jc5lvl-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /home/jaoreir/core.126998)


Crash log on an intel laptop:

#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007f869d383315, pid=1905, tid=2444
#
# JRE version: OpenJDK Runtime Environment (21.0.6+7) (build 21.0.6+7-Ubuntu-122.04.1)
# Java VM: OpenJDK 64-Bit Server VM (21.0.6+7-Ubuntu-122.04.1, mixed mode, tiered, compressed class ptrs, z gc, linux-amd64)
# Problematic frame:
# C  [libvulkan_intel.so+0x383315]  wsi_CreateXcbSurfaceKHR+0x15
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/gsman0cwlms2l679bla5vgmf21jc5lvl-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /home/jaoreir/core.1905)
#
```

### Additional context

These are some things I've tried that didn't change the outcome:
- Changing nvidia drivers to an older working version 565
- Overriding bitwig to other versions
- Enabling or disabling musnix flake (https://github.com/musnix/musnix)
- Changing `hardware.graphics.enable` to either true or false
- Using the unstable version of `bitwig-studio` in home-manager
- Changing linux kernel version to older working version 6.12.25

I made a post on nixos discourse earlier: https://discourse.nixos.org/t/bitwig-studio-segfaults-on-recent-nixos-or-home-manager-flakes-25-05-24-11/64738


### System metadata

#### 25.05 system

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`
 
#### 24.11 system
 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.29, NixOS, 24.11 (Vicuna), 24.11.20250521.2baa12f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"musnix, nix-ld, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/0966yw276wcd30l1ky55fscmn8i5vimc-source`


### Notify maintainers

@bfortz  @michalrus  @mrVanDalo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410805
