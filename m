From: "tschan" <tschan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nsncd service fails to start on unstable
Date: Fri, 27 Sep 2024 14:45:51 +0000
Message-ID: <344901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344901
X-GitHub-Login: tschan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nsncd service fails to start on boot on unstable which results in a boot failure for me. This behavior started for me after upgrading from 9357f4f23713673f310988025d9dc261c20e70c6 to 30439d93eb8b19861ccbe3e581abf97bdc91b093.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade to 30439d93eb8b19861ccbe3e581abf97bdc91b093
2. Profit!

### Expected behavior
nsncd service should correctly start.

### Additional context
Output of `journalctl -u nscd -b -1`:
```
Sep 27 07:57:38 desktop-nixos systemd[1]: Starting Name Service Cache Daemon (nsncd)...
Sep 27 07:57:39 desktop-nixos nsncd[2794]: Sep 27 05:57:38.922 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
Sep 27 07:57:39 desktop-nixos nsncd[2794]: Error: Read-only file system (os error 30)
Sep 27 07:57:38 desktop-nixos systemd[1]: nscd.service: Main process exited, code=exited, status=1/FAILURE
Sep 27 07:57:38 desktop-nixos systemd[1]: nscd.service: Failed with result 'exit-code'.
Sep 27 07:57:38 desktop-nixos systemd[1]: Failed to start Name Service Cache Daemon (nsncd).
Sep 27 07:57:39 desktop-nixos systemd[1]: Stopped Name Service Cache Daemon (nsncd).
Sep 27 07:57:39 desktop-nixos systemd[1]: Starting Name Service Cache Daemon (nsncd)...
Sep 27 07:57:39 desktop-nixos nsncd[3194]: Sep 27 05:57:39.031 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
Sep 27 07:57:39 desktop-nixos nsncd[3194]: Error: Read-only file system (os error 30)
Sep 27 07:57:39 desktop-nixos systemd[1]: nscd.service: Main process exited, code=exited, status=1/FAILURE
Sep 27 07:57:39 desktop-nixos systemd[1]: nscd.service: Failed with result 'exit-code'.
Sep 27 07:57:39 desktop-nixos systemd[1]: Failed to start Name Service Cache Daemon (nsncd).
Sep 27 07:57:39 desktop-nixos systemd[1]: nscd.service: Scheduled restart job, restart counter is at 1.
Sep 27 07:57:39 desktop-nixos systemd[1]: Starting Name Service Cache Daemon (nsncd)...
Sep 27 07:57:39 desktop-nixos nsncd[3329]: Sep 27 05:57:39.209 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
Sep 27 07:57:39 desktop-nixos nsncd[3329]: Error: Read-only file system (os error 30)
Sep 27 07:57:39 desktop-nixos systemd[1]: nscd.service: Main process exited, code=exited, status=1/FAILURE
Sep 27 07:57:39 desktop-nixos systemd[1]: nscd.service: Failed with result 'exit-code'.
Sep 27 07:57:39 desktop-nixos systemd[1]: Failed to start Name Service Cache Daemon (nsncd).
Sep 27 07:57:39 desktop-nixos systemd[1]: nscd.service: Scheduled restart job, restart counter is at 2.
Sep 27 07:57:39 desktop-nixos systemd[1]: nscd.service: Start request repeated too quickly.
Sep 27 07:57:39 desktop-nixos systemd[1]: nscd.service: Failed with result 'exit-code'.
Sep 27 07:57:39 desktop-nixos systemd[1]: Failed to start Name Service Cache Daemon (nsncd).
```
### Notify maintainers
@flokli @picnoir

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11.20240921.9357f4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - nixpkgs: `/etc/nix/path/nixpkgs
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344901
