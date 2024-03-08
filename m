From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `switch-to-configuration` displays unrelated units being started
Date: Fri, 08 Mar 2024 16:30:09 +0000
Message-ID: <294303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294303
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running `switch-to-configuration test` (or `switch`) and the `systemctl start $units_to_start` takes a moment, unrelated services that were started in the meantime are listed below "the following new units were started".

### Steps To Reproduce
Steps to reproduce the behavior:
1. Define a new systemd service that delays activation (e.g. a oneshot service with a `sleep 10`). Or copy `switch-to-configuration.pl` into your `~` and hack the sleep below `system("$new_systemd/bin/systemctl", "start", "--", sort(keys(%units_to_start))) == 0 or $res = 4;`.
2. run `switch-to-configuration test`
3. right after `starting the following new units` appears, SSH into the machine with a user that doesn't have an active session yet.
4. Now you should see the following log lines:
```
the following new units were started: run-user-988.mount, user-runtime-dir@988.service, user@988.service
```
### Expected behavior
In the example I gave, I'd expect `run-user-988.mount, user-runtime-dir@988.service, user@988.service` to not be listed below "the following new units were started".

### Screenshots
No.

### Additional context
This happens because all units listed under "the following new units were started" are units that were inactive before, but found to be active by `get_active_units()`.

### Notify maintainers

cc @dasj

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.80, NixOS, 23.11 (Tapir), 23.11.20240304.edbe5b5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - nixpkgs: `/nix/store/fdk7fc69g8fid92y8cbb6sg6lvc3p04f-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294303
