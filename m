From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Misleading name for `services.snapper.snapshotInterval` option
Date: Thu, 22 Feb 2024 00:52:10 +0000
Message-ID: <290519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290519
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The value for  `services.snapper.snapshotInterval` gets used for the `startAt` option of a systemd service (which is in turn used for an `OnCalendar` value of a systemd timer), and that means it's actually a calendar value and not an interval. Since `services.snapper.cleanupInterval` is actually an interval (aka timespan in systemd terms, like `2h` for example) it's a very confusing option name. See `man systemd.time` for the difference between the two types of values.

https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/misc/snapper.nix

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try setting `services.snapper.snapshotInterval` to `1h` and see that it doesn't work. For example you might get:
```
Failed to restart snapper-timeline.timer: Unit snapper-timeline.timer has a bad unit file setting.
```
3. Run `systemd-analyze calendar "1hr"` and see that timespans and calendar values are different things.

### Expected behavior
Use a name that reflects the calendar value that is expected like `snapshotOnCalendar`. See [services.offlineimap.onCalendar](https://search.nixos.org/options?channel=23.11&show=services.offlineimap.onCalendar&from=0&size=50&sort=relevance&type=packages&query=calendar) for example.

But honestly now that I'm looking through all the uses of `interval` in the NixOS options, this problem is everywhere... :(

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67-rt20, NixOS, 23.11 (Tapir), 23.11.20231220.d65bcea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lnbafzxw52r0w55hwbcrsdkvk5fymv3l-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290519
