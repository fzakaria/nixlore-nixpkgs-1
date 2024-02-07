From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zigbee2mqtt service doesn't settle into `active` state
Date: Wed, 07 Feb 2024 12:01:59 +0000
Message-ID: <286977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286977
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `zigbee2mqtt` service won't enter the `active` state.

I instead see (`journalctl -u zigbee2mqtt.service | grep systemd`) logs like this.
```
Feb 07 04:46:59 hostname systemd[1]: zigbee2mqtt.service: start operation timed out. Terminating.
Feb 07 04:46:59 hostname systemd[1]: zigbee2mqtt.service: Failed with result 'timeout'.
Feb 07 04:46:59 hostname systemd[1]: Failed to start Zigbee2mqtt Service.
Feb 07 04:46:59 hostname systemd[1]: zigbee2mqtt.service: Consumed 14.707s CPU time, received 527.7K IP traffic, sent 321.5K IP traffic.
Feb 07 04:46:59 hostname systemd[1]: zigbee2mqtt.service: Scheduled restart job, restart counter is at 1.
Feb 07 04:46:59 hostname systemd[1]: Starting Zigbee2mqtt Service...
Feb 07 04:48:30 hostname systemd[1]: zigbee2mqtt.service: start operation timed out. Terminating.
Feb 07 04:48:30 hostname systemd[1]: zigbee2mqtt.service: Failed with result 'timeout'.
Feb 07 04:48:30 hostname systemd[1]: Failed to start Zigbee2mqtt Service.
Feb 07 04:48:30 hostname systemd[1]: zigbee2mqtt.service: Consumed 13.179s CPU time, 516.0K memory peak, no IO, received 524.2K IP traffic, sent>
Feb 07 04:48:30 hostname systemd[1]: zigbee2mqtt.service: Scheduled restart job, restart counter is at 2.
Feb 07 04:48:30 hostname systemd[1]: Starting Zigbee2mqtt Service...
Feb 07 04:50:01 hostname systemd[1]: zigbee2mqtt.service: start operation timed out. Terminating.
Feb 07 04:50:01 hostname systemd[1]: zigbee2mqtt.service: Failed with result 'timeout'.
Feb 07 04:50:01 hostname systemd[1]: Failed to start Zigbee2mqtt Service.
Feb 07 04:50:01 hostname systemd[1]: zigbee2mqtt.service: Consumed 13.198s CPU time, received 524.2K IP traffic, sent 316.5K IP traffic.
Feb 07 04:50:01 hostname systemd[1]: zigbee2mqtt.service: Scheduled restart job, restart counter is at 3.
Feb 07 04:50:01 hostname systemd[1]: Starting Zigbee2mqtt Service...
Feb 07 04:51:31 hostname systemd[1]: zigbee2mqtt.service: start operation timed out. Terminating.
Feb 07 04:51:32 hostname systemd[1]: zigbee2mqtt.service: Failed with result 'timeout'.
Feb 07 04:51:32 hostname systemd[1]: Failed to start Zigbee2mqtt Service.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install & configure `zigbee2mqtt`
2. Observe the service's state is stuck at `activating`
3. systemd will continue to restart the service

### Expected behavior

Service starts up, become `active` and is permitted to continue to run, by systemd.

### Additional context

I believe the problem was introduced in 165326d2ca6, and can fix locally with:
```nix
systemd.services.zigbee2mqtt.serviceConfig.Type = lib.mkForce "exec";
```
Happy to put in the fix (`Type = "Exec";`) if this is desired.

### Notify maintainers

@mweinelt

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.46, NixOS, 24.05 (Uakari), 24.05pre580425.faf912b08657`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286977
