From: "ludat" <ludat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running any program that has a built in profile through firejail using the console fails
Date: Tue, 19 Dec 2023 00:26:15 +0000
Message-ID: <275303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275303
X-GitHub-Login: ludat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running firejail using the console fails if the executable has a configured profile for it (like chromium or firefox)

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable `firejail` using `programs.firejail.enable = true;`
2. install any program that already has a profile like `firefox` (`$ firejail firefox`)
3. firejail reports an error and exists inmediately

### Expected behavior
Firejail reports (among other things):
```
$ firejail firefox -no-remote
...
Error: no suitable firefox executable found
...
```
### Additional context

I think the problem is that the path where the firefox binary lives (synlinked by nixos) is blacklisted so it's not available.

Running the program with `--debug` (`firejail --debug firefox`) throws:
```
Searching $PATH for firefox
trying #/home/ludat/.local/share/zinit/polaris/bin/firefox#
trying #/nix/store/skxsvpikra00khvj8lq9w6w594rixrdj-kitty-0.31.0/bin/firefox#
trying #/nix/store/9v6mh81k620slvkc2akrqxa34z33kgm0-imagemagick-7.1.1-21/bin/firefox#
trying #/nix/store/ifx5q9x3vcck3b01wb9h47x7va00snkd-ncurses-6.4-dev/bin/firefox#
trying #/run/wrappers/bin/firefox-#
trying #/home/ludat/.nix-profile/bin/firefox#
trying #/nix/profile/bin/firefox#
trying #/home/ludat/.local/state/nix/profile/bin/firefox#
trying #/etc/profiles/per-user/ludat/bin/firefox#
trying #/nix/var/nix/profiles/default/bin/firefox#
trying #/run/current-system/sw/bin/firefox#
trying #/home/ludat/.ghcup/bin/firefox#
trying #/home/ludat/.cabal/bin/firefox#
trying #/home/ludat/.emacs.d/bin/firefox#
trying #/home/ludat/.nix-profile/bin/firefox#
trying #/home/ludat/.ghcup/bin/firefox#
trying #/home/ludat/.cabal/bin/firefox#
trying #/home/ludat/.emacs.d/bin/firefox#
trying #/home/ludat/.nix-profile/bin/firefox#
Error: no suitable firefox executable found
monitoring pid 11

Sandbox monitor: waitpid 11 retval 11 status 256

Parent is shutting down, bye...
```
And finally running `firejail --whitelist=/run/current-system/sw/ firefox` works fine

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 24.05 (Uakari), 24.05.20231211.a9bf124`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(ludat): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275303
