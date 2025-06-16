From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: Deadlock when building
Date: Mon, 16 Jun 2025 19:00:20 +0000
Message-ID: <417303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417303
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I ran `sudo nixos boot --flake .#` like normal. I did it earlier in the day and it worked fine, but wanted to change something later. Nothing happened for a while.

### Steps to reproduce

Not sure exactly. It is a dirty tree.

### Expected behaviour

It builds

### Screenshots

_No response_

### Relevant log output
```console
Here's some "verbose" output with a backtrace after hitting Ctrl+C

❯ sudo nixos-rebuild boot --verbose --show-trace --flake .#
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///home/rsmyth/.config/nix#nixosConfigurations."work".config.system.build.nixos-rebuild', '-v', '--show-trace', '--no-link'], kwargs={'stdout': -1, 'stderr': -1}, extra_env=None
^CTraceback (most recent call last):
  File "/nix/store/zzrm6ag7f6g107qvri5sdkwy2yr61ail-nixos-rebuild-ng-0.0.0/bin/.nixos-rebuild-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/zzrm6ag7f6g107qvri5sdkwy2yr61ail-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 578, in main
    execute(sys.argv)
  File "/nix/store/zzrm6ag7f6g107qvri5sdkwy2yr61ail-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 366, in execute
    reexec(argv, args, build_flags, flake_build_flags)
  File "/nix/store/zzrm6ag7f6g107qvri5sdkwy2yr61ail-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/__init__.py", line 285, in reexec
    drv = nix.build_flake(
          ^^^^^^^^^^^^^^^^
  File "/nix/store/zzrm6ag7f6g107qvri5sdkwy2yr61ail-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/nix.py", line 89, in build_flake
    r = run_wrapper(run_args, stdout=PIPE, stderr=PIPE if quiet else None)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zzrm6ag7f6g107qvri5sdkwy2yr61ail-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages/nixos_rebuild/process.py", line 137, in run_wrapper
    r = subprocess.run(
        ^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/subprocess.py", line 550, in run
    stdout, stderr = process.communicate(input, timeout=timeout)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/subprocess.py", line 1209, in communicate
    stdout, stderr = self._communicate(input, endtime, timeout)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/subprocess.py", line 2115, in _communicate
    ready = selector.select(timeout)
            ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/selectors.py", line 415, in select
    fd_event_list = self._selector.poll(timeout)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
KeyboardInterrupt
```
### Additional context

I reran it with Old nixos-rebuild with `sudo , nixos-rebuild boot --log-format internal-json --show-trace --flake .# &| nom --json` and it worked fine.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.1-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11.20250614.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rsmyth/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rsmyth/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rsmyth/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rsmyth/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3bpcfg9842vvcka9g4rb6ab600j0yxmj-lix-2.91.1/share`
 - nixpkgs: `/nix/store/j2ryywjshc757p87f18cgg5f8dzd5dh5-source`

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417303
