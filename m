From: "amatrelan" <amatrelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hyprland crashes on startup
Date: Fri, 05 Apr 2024 17:34:52 +0000
Message-ID: <301892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301892
X-GitHub-Login: amatrelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to launch `Hyprland` from tty or elsewhere it crashes

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to latest (nixpkgs) master
2. (in tty) `Hyprland`
3. Crash

### Expected behavior
To Hyprland to launch correctly.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
When I launch `Hyprland` outputs to `stderr` this:
```
amdgpu: amdgpu_cs_ctx_create2 failed. (-13)
terminate called after throwing an instance of 'std::filesystem::__cxx11::filesystem_error'
  what():  filesystem error: status: Permission denied [/usr/share/icons]
```
Seems to be that it expects some hard coded folder to exists and it crashes because it doesn't.

### Notify maintainers
@wozeparrot @fufexan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.24, NixOS, 24.05 (Uakari), 24.05.20240403.fd281bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/n2g5cqwv8qf5p6vjxny6pg3blbdij12k-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301892
