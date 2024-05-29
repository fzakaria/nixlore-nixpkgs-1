From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't update my system due to a weird bug with `systemd-boot-builder.py`
Date: Wed, 29 May 2024 07:58:10 +0000
Message-ID: <315547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315547
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I run `nixos-rebuild --flake .\# boot` and I get:
```
Traceback (most recent call last):
  File "/nix/store/870i4idnpkj45zcd39ccxj14vc0vkcki-bza6dmx1w5c0xrvs1m7704ijnzqcrsfi-systemd-boot", line 394, in <module>
    main()
  File "/nix/store/870i4idnpkj45zcd39ccxj14vc0vkcki-bza6dmx1w5c0xrvs1m7704ijnzqcrsfi-systemd-boot", line 377, in main
    install_bootloader(args)
  File "/nix/store/870i4idnpkj45zcd39ccxj14vc0vkcki-bza6dmx1w5c0xrvs1m7704ijnzqcrsfi-systemd-boot", line 320, in install_bootloader
    gens = get_generations()
           ^^^^^^^^^^^^^^^^^
  File "/nix/store/870i4idnpkj45zcd39ccxj14vc0vkcki-bza6dmx1w5c0xrvs1m7704ijnzqcrsfi-systemd-boot", line 195, in get_generations
    gen_list = subprocess.check_output([
               ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/subprocess.py", line 466, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['/nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/bin/nix-env', '--list-generations', '-p', '/nix/var/nix/profiles/system', '--option', 'build-users-group', '']' died with <Signals.SIGSEGV: 11>.
warning: error(s) occurred while switching to the new configuration
```
Additionally (it might be related), I'm experiencing the following issue:

https://discourse.nixos.org/t/nix-daemon-service-wont-start-but-sudo-nix-daemon-works/46072

I'm rather frustrated about these issues because I haven't done anything different in this system upgrade, and it seems I experience issues no body else experiences because I got no replies on discourse...

Here are further steps I did to try to debug the issue:

Running manually the command that fails, seems to work:
```
$ sudo /nix/store/j7rp0y3ii1w3dlbflbxlv4g7hbaaz3bs-nix-2.18.2/bin/nix-env --list-generations -p /nix/var/nix/profiles/system --option build-users-group ""
 376   2024-05-27 16:38:40   
 377   2024-05-27 18:36:23   
 378   2024-05-29 09:49:38   (current)
```
I also learned that the script that calls this `nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py` is the `switch-to-configuration.pl` script, but that didn't led me to anything suspicious.

### Steps To Reproduce

I am not sure how to do this, perhaps you'd get the same issues if you'd simply upgrade your system to the current `nixos-unstable`. The Nixpkgs revisions I'm switching to is  bfb7a882678e518398ce9a31a881538679f6f092 .

### Expected behavior

No error, and `nixos-rebuild` switches my configuration just fine.

### Additional context

Probably not relevant, but this system upgrade is a bit critical for me, because I'm trying to workaround this issue with nvidia_x11 video driver: https://bbs.archlinux.org/viewtopic.php?pid=2155426#p2155426

### Notify maintainers

I'm ccing anyone who contributed to `nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py` in 2024, because I don't think there is an official maintainer:

- @Mic92
- @RaitoBezarius
- @r-vdp
- @sdht0

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.10-lqx1, NixOS, 24.11 (Vicuña), 24.11.20240524.bfb7a88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/z71lmgd0ydfnax1b13zbrls5idf1y7ak-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315547
