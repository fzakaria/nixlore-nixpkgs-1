From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `save-hwclock.service` fails when shutting down system when `system.etc.overlay.mutable = false;`
Date: Sun, 03 Nov 2024 04:18:27 +0000
Message-ID: <353277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353277
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
```
-- Boot 2e5402adc96b4ece894e47c74898d1b8 --
Nov 03 12:04:06 dust systemd[1]: Starting Save Hardware Clock...
Nov 03 12:04:07 dust hwclock[2144]: hwclock: cannot open /etc/adjtime: Read-only file system
Nov 03 12:04:07 dust systemd[1]: save-hwclock.service: Main process exited, code=exited, status=1/FAILURE
Nov 03 12:04:07 dust systemd[1]: save-hwclock.service: Failed with result 'exit-code'.
Nov 03 12:04:07 dust systemd[1]: Failed to start Save Hardware Clock.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the following options:
```nix
services.userborn.enable = true;
system.etc.overlay.enable = true;
system.etc.overlay.mutable = false;
```
2. Shutdown system, see red text appears

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@nikstur (git blame etc.nix)

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0-rc4, NixOS, 24.11 (Vicuna), 24.11.20241102.24749f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/pwf3x8bq9f2gmpshzgn7fq58g8f24fs9-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353277
