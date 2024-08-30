From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.sing-box.enable` is broken when `system.etc.overlay.mutable = false`
Date: Fri, 30 Aug 2024 18:13:41 +0000
Message-ID: <338443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338443
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set the following options
  ```nix
  system.etc.overlay.enable = true;
  system.etc.overlay.mutable = false;
  services.userborn.enable = true;
  
  services.sing-box.enable = true;
  services.sing-box.settings = "...";
  ```
2. See failing sing-box systemd service

### Expected behavior
A clear and concise description of what you expected to happen.

sing-box should work as excepted.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

log:
```shellsession
$ journalctl -b -1 -u sing-box.service
Aug 31 02:00:13 dust systemd[1]: Starting sing-box service...
Aug 31 02:00:13 dust sing-box-pre-start[1797]: mkdir: cannot create directory ‘/etc/sing-box’: Read-only file system
Aug 31 02:00:13 dust systemd[1]: sing-box.service: Control process exited, code=exited, status=1/FAILURE
Aug 31 02:00:13 dust systemd[1]: sing-box.service: Failed with result 'exit-code'.
Aug 31 02:00:13 dust systemd[1]: Failed to start sing-box service.
Aug 31 02:00:23 dust systemd[1]: sing-box.service: Scheduled restart job, restart counter is at 1.
Aug 31 02:00:23 dust systemd[1]: Starting sing-box service...
Aug 31 02:00:23 dust sing-box-pre-start[2171]: mkdir: cannot create directory ‘/etc/sing-box’: Read-only file system
Aug 31 02:00:23 dust systemd[1]: sing-box.service: Control process exited, code=exited, status=1/FAILURE
Aug 31 02:00:23 dust systemd[1]: sing-box.service: Failed with result 'exit-code'.
Aug 31 02:00:23 dust systemd[1]: Failed to start sing-box service.
Aug 31 02:00:34 dust systemd[1]: sing-box.service: Scheduled restart job, restart counter is at 2.
Aug 31 02:00:34 dust systemd[1]: Starting sing-box service...
Aug 31 02:00:34 dust sing-box-pre-start[2765]: mkdir: cannot create directory ‘/etc/sing-box’: Read-only file system
Aug 31 02:00:34 dust systemd[1]: sing-box.service: Control process exited, code=exited, status=1/FAILURE
Aug 31 02:00:34 dust systemd[1]: sing-box.service: Failed with result 'exit-code'.
Aug 31 02:00:34 dust systemd[1]: Failed to start sing-box service.
Aug 31 02:00:43 dust systemd[1]: Stopped sing-box service.
```
### Notify maintainers

@NickCao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.11 (Vicuna), 24.11.20240827.a6292e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/h1v7aq3k9wy0i5l53cirm7kka7fsipji-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338443
