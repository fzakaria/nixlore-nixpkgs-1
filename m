From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: incredible ssh connection spam when using remote builds
Date: Thu, 01 Feb 2024 14:04:32 +0000
Message-ID: <285552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285552
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

When nixos-rebuild is used with `--build-host`, it creates about 5000 SSH connections to the host during the drv copying phase resulting in a huge wall of logspam in the journal of that host:
```
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:10 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:11 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:11 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:11 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:11 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
Feb 01 14:54:11 URANOS nix-daemon[43542]: accepted connection from pid 55823, user atemu
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-rebuild boot --build-host host --target-host host` from a mac where `host` is some remote host (in my case VM inside the mac)
2. `journalctl -ef`

### Expected behavior
A clear and concise description of what you expected to happen.

It should open one connection to copy the build closure, not 5000.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Profpatsch @Enzime

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285552
