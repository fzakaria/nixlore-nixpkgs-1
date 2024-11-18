From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire tests failing due to lack of ALSA plugin configuration
Date: Mon, 18 Nov 2024 16:01:16 +0000
Message-ID: <357004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357004
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The [*nixos.tests.installed-tests.pipewire.x86_64-linux* test currently fails](https://hydra.nixos.org/build/279003846/nixlog/1) on *master*.
After some debugging I think the ALSA plugins are probably be missing.

way of reproducing the environment with strace
Grab the *nixos-test-driver* (in my case `/nix/store/z0w2d8cqjgg8fkcwad40midd3qx7fh12-nixos-test-driver-pipewire-1.2.5/bin/nixos-test-driver`) and run it with `--interactive`, then use `machine.shell_interact()` for a shell, and wait for everything to be up.
Then hit Enter once for a proper prompt and run this (with appropriate paths for *strace* and the *installed-tests* of course):
```bash
mkdir -p /tmp/foo/installed-tests/pipewire && sed -E "s#Exec=#Exec=/nix/store/f7fx11v29srmyzqyyj3zwsmv8k4szfm7-strace-6.11/bin/strace -fftts 8192 #" /nix/store/5g49ip9d87gb7kybaf8860va0zyv3lwy-pipewire-1.2.5-installedTests/share/installed-tests/pipewire-0.3/pw-test-pipewire-alsa-stress.test > /tmp/foo/installed-tests/pipewire/foo.test && gnome-desktop-testing-runner -d /tmp/foo
```
For me this yields *Unknown PCM pipewire*, and looking at the *open()* calls also does not include anything that looks even vaguely like [the pipewire ALSA plugin configuration](https://github.com/NixOS/nixpkgs/blob/dcccac396c976154f2e4e6e149ff7b79fc6a54f3/nixos/modules/services/desktops/pipewire/pipewire.nix#L382-L396).
Said configuration also does not seem to be linked into */etc* on the test VM either.

## Steps To Reproduce
```bash
# with the referenced nixpkgs being current *master*
nix build --log-format multiline --no-link --print-out-paths --print-build-logs -v -f /path/to/nixpkgs pipewire.tests.installed-tests
```
You will see something like this before the stacktrace:
```text
vm-test-run-pipewire> FAIL: pipewire-0.3/pw-test-pipewire-alsa-stress.test (Child process exited with code 1)
vm-test-run-pipewire> SUMMARY: total=22; passed=21; skipped=0; failed=1; user=3.9s; system=5.5s; maxrss=4700
```
## Expected behavior

All tests pass.

This can either be solved by providing the ALSA plugin configuration, or by removing the test.
Since people use those ALSA plugins I think it would be good to have them tested.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.05 (Uakari), 24.05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1-pre20240926-4422a64
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/bwrx2apv117ad62vd2ya0gc56jy0ak31-lix-2.91.1-pre20240926-4422a64/share`
 - nixpkgs: `/nix/store/b309kyd5hrvrrf5z5xbqglmb1hhm8n6p-source`

## Notify maintainers

- @Kranzes
- @K900

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357004
