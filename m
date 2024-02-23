From: "kstaniek" <kstaniek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty does not start: [glfw error 65542]: EGL: Failed to get EGL display: Success
Date: Fri, 23 Feb 2024 10:46:03 +0000
Message-ID: <290847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290847
X-GitHub-Login: kstaniek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Kitty installed from nixpkgs does not start on fresh Ubuntu 22.04.4 LTS and raises an error:
```
[054 11:34:56.128878] [glfw error 65542]: EGL: Failed to get EGL display: Success
[054 11:34:56.133688] Traceback (most recent call last):
  File "/nix/store/xb3k7q8wpi3d8nsb0vlcwbdncaj5zy6k-kitty-0.32.2/bin/../lib/kitty/kitty/main.py", line 561, in main
    _main()
  File "/nix/store/xb3k7q8wpi3d8nsb0vlcwbdncaj5zy6k-kitty-0.32.2/bin/../lib/kitty/kitty/main.py", line 553, in _main
    run_app(opts, cli_opts, bad_lines)
  File "/nix/store/xb3k7q8wpi3d8nsb0vlcwbdncaj5zy6k-kitty-0.32.2/bin/../lib/kitty/kitty/main.py", line 296, in __call__
    _run_app(opts, args, bad_lines)
  File "/nix/store/xb3k7q8wpi3d8nsb0vlcwbdncaj5zy6k-kitty-0.32.2/bin/../lib/kitty/kitty/main.py", line 268, in _run_app
    window_id = create_os_window(
                ^^^^^^^^^^^^^^^^^
ValueError: Failed to create GLFWwindow
```
Kitty version from nixpkgs:
```
kitty --version
kitty 0.32.2 created by Kovid Goyal
```
The binary downloaded from `https://github.com/kovidgoyal/kitty/releases/download/v0.32.2/kitty-0.32.2-x86_64.txz`
works like a charm.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install kitty nix package on fresh Ubuntu 22.04
2. ...
3. ...

### Expected behavior
It is expected to work the same a binary built from developer page

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
warning: unknown setting 'upgrade-nix-store-path-url'
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/g09jbj92l7j0wsvnch87z93mz9s8pz4i-nix-info
copying path '/nix/store/g09jbj92l7j0wsvnch87z93mz9s8pz4i-nix-info' from 'https://cache.nixos.org'...
warning: unknown setting 'upgrade-nix-store-path-url'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-18-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: unknown setting 'upgrade-nix-store-path-url'
 - version: `nix-env (Nix) 2.18.1`
warning: unknown setting 'upgrade-nix-store-path-url'
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290847
