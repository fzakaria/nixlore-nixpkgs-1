From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd-refresh: sometimes causes activation to fail (probably on version upgrade
Date: Tue, 13 Feb 2024 16:41:53 +0000
Message-ID: <288598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288598
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
warning: the following units failed: fwupd-refresh.service

× fwupd-refresh.service - Refresh fwupd metadata and update motd
     Loaded: loaded (/etc/systemd/system/fwupd-refresh.service; linked; preset: enabled)
    Drop-In: /nix/store/9csjy6yv2qdh3h56arg8656by164fb0p-system-units/fwupd-refresh.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Tue 2024-02-13 08:33:39 PST; 343ms ago
TriggeredBy: ● fwupd-refresh.timer
       Docs: man:fwupdmgr(1)
   Main PID: 412378 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 19ms

Feb 13 08:33:37 xeep systemd[1]: Starting Refresh fwupd metadata and update motd...
```
Looks like a client/server mismatch during upgrade. Would be great if we can protect against this failure mode:
```
❯ sudo systemctl status fwupd-refresh
× fwupd-refresh.service - Refresh fwupd metadata and update motd
     Loaded: loaded (/etc/systemd/system/fwupd-refresh.service; linked; preset: enabled)
    Drop-In: /nix/store/9csjy6yv2qdh3h56arg8656by164fb0p-system-units/fwupd-refresh.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Tue 2024-02-13 08:33:39 PST; 7min ago
TriggeredBy: ● fwupd-refresh.timer
       Docs: man:fwupdmgr(1)
   Main PID: 412378 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 19ms

Feb 13 08:33:37 xeep systemd[1]: Starting Refresh fwupd metadata and update motd...
Feb 13 08:33:39 xeep fwupdmgr[412378]: Idle…: 0%
Feb 13 08:33:39 xeep fwupdmgr[412378]: Unsupported daemon version 1.9.13, client version is 1.9.12
Feb 13 08:33:39 xeep systemd[1]: fwupd-refresh.service: Main process exited, code=exited, status=1/FAILURE
Feb 13 08:33:39 xeep systemd[1]: fwupd-refresh.service: Failed with result 'exit-code'.
Feb 13 08:33:39 xeep systemd[1]: Failed to start Refresh fwupd metadata and update motd.
```
Sorry, don't have a ton of time to dig in. This is on current `nixos-unstable`.

### Steps To Reproduce

Not sure.

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/288598
