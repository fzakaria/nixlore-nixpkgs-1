From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: Doesn't take into account repo files checked out elsewhere than besides the `.git` (read bare) folder
Date: Sun, 06 Jul 2025 13:42:48 +0000
Message-ID: <422940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422940
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug
```
2025-07-06 15:36:20+02:00 ~/Doc/sr./nix-configs w/❄️nix-shell-envw/🧙
x10an14@home-desktop ❯ : nixos-rebuild --verbose build
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file://../../../.git/modules/nix-configs#nixosConfigurations."home-desktop".config.system.build.toplevel', '-v'], kwargs={'stdout': -1}, extra_env=None
error: getting status of '/home/x10an14/Documents/.git/modules/nix-configs': No such file or directory
Traceback (most recent call last):
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 367, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 325, in execute
    services.build_and_activate_system(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        action=action,
        ^^^^^^^^^^^^^^
    ...<10 lines>...
        flake_common_flags=flake_common_flags,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 293, in build_and_activate_system
    path_to_config = _build_system(
        attr,
    ...<11 lines>...
        flake_common_flags=flake_common_flags,
    )
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 165, in _build_system
    path_to_config = nix.build_flake(
        attr,
    ...<2 lines>...
        | {"no_link": no_link, "dry_run": dry_run},
    )
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/nix.py", line 88, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/process.py", line 137, in run_wrapper
    r = subprocess.run(
        run_args,
    ...<7 lines>...
        **kwargs,
    )
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file://../../../.git/modules/nix-configs#nixosConfigurations."home-desktop".config.system.build.toplevel', '-v']' returned non-zero exit status 1.

2025-07-06 15:36:25+02:00 ~/Doc/sr./nix-configs w/❄️nix-shell-envw/🧙
x10an14@home-desktop ❌1 ❯ : ls -l /etc/nixo* /etc/static/nixo*| select name type inode user group target
─#─┬───────name────────┬──type───┬───inode───┬─user─┬─group─┬──────────────────target───────────────────
 0 │ /etc/nixos        │ symlink │   1253758 │ root │ root  │ /etc/static/nixos
 1 │ /etc/static/nixos │ symlink │ 263204636 │ root │ root  │ /home/x10an14/Documents/sr.ht/nix-configs
─#─┴───────name────────┴──type───┴───inode───┴─user─┴─group─┴──────────────────target───────────────────

2025-07-06 15:36:28+02:00 ~/Doc/sr./nix-configs w/❄️nix-shell-envw/🧙
x10an14@home-desktop ❯ : pwd
/home/x10an14/Documents/sr.ht/nix-configs

2025-07-06 15:36:31+02:00 ~/Doc/sr./nix-configs w/❄️nix-shell-envw/🧙
x10an14@home-desktop ❯ : bat .git
───────┬─────────────────────────────────────────────
       │ File: .git
───────┼─────────────────────────────────────────────
   1   │ gitdir: ../../../.git/modules/nix-configs
───────┴─────────────────────────────────────────────

2025-07-06 15:36:33+02:00 ~/Doc/sr./nix-configs w/❄️nix-shell-envw/🧙
x10an14@home-desktop ❯ :  
```
### Steps to reproduce

1. Make a git repo: `cd $(mktemp -d) && git init && git commit --allow-empty`
1. Add your nix-config git repo as a submodule of the previously created repo
1. Symlink `/etc/nixos` to your new submodule-clone of git repo containing nix config
1. Try to use `nixos-rebuild`(-ng, now that it's the new default)

### Expected behaviour

That `nixos-rebuild-ng` manages to resolve correct path for git repo's `.git/` folder _AND_ the checked out files

### Screenshots

_No response_

### Relevant log output
```console
> nixos-rebuild --verbose build
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file://../../../.git/modules/nix-configs#nixosConfigurations."home-desktop".config.system.build.toplevel', '-v'], kwargs={'stdout': -1}, extra_env=None
error: getting status of '/home/x10an14/Documents/.git/modules/nix-configs': No such file or directory
Traceback (most recent call last):
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 367, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 325, in execute
    services.build_and_activate_system(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        action=action,
        ^^^^^^^^^^^^^^
    ...<10 lines>...
        flake_common_flags=flake_common_flags,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 293, in build_and_activate_system
    path_to_config = _build_system(
        attr,
    ...<11 lines>...
        flake_common_flags=flake_common_flags,
    )
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 165, in _build_system
    path_to_config = nix.build_flake(
        attr,
    ...<2 lines>...
        | {"no_link": no_link, "dry_run": dry_run},
    )
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/nix.py", line 88, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
  File "/nix/store/cajf23dsz4rvhx3fhagy9yvisswgfwg1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/process.py", line 137, in run_wrapper
    r = subprocess.run(
        run_args,
    ...<7 lines>...
        **kwargs,
    )
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file://../../../.git/modules/nix-configs#nixosConfigurations."home-desktop".config.system.build.toplevel', '-v']' returned non-zero exit status 1.
```
### Additional context

Symlinks + git submodules

### System metadata
```
2025-07-06 15:36:33+02:00 ~/Doc/sr./nix-configs w/❄️nix-shell-envw/🧙
x10an14@home-desktop ❯ : nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.11 (Xantusia), 25.11.20250704.5c724ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - channels(x10an14): `""`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`
```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/422940
