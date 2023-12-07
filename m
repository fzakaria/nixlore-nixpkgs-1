From: "pkel" <pkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing dependency for netdata service
Date: Thu, 07 Dec 2023 15:38:48 +0000
Message-ID: <272702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272702
X-GitHub-Login: pkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`services.netdata` depends on `logger` utility to dispatch health alarms via syslog. The netdata systemd unit does not load this command into the environment.

### Steps To Reproduce
Configure netdata with the below config. Trigger alarm, e.g. fill disk to >95%. Observe that netdata logs that it wants to send the alarm, but then doesn't do it.
```nix
services.netdata = {
  enable = true;
  configDir."health_alarm_notify.conf" = pkgs.writeText "health_alarm_notify.conf" ''
      SEND_SYSLOG="YES"
    '';
  configDir.".opt-out-from-anonymous-statistics" = pkgs.writeText ".opt-out-from-anonymous-statistics" "";
};
```
### Expected behavior
Netdata should dispatch the alarm to syslog facility local6.

### Screenshots
Not applicable.

### Additional context

This fixes the problem. I'll prepare a PR.
```nix
systemd.services.netdata.path = [ pkgs.util-linux ];
```
Test alarms can be sent by loading the environment of the netdata systemd unit, then run `/libexec/netdata/plugins.d/alarm-test.sh test`. The command will fail and tell you that `dirname` and `logger` are missing.

Netdata dogs mentions the dependency on `logger` command: https://learn.netdata.cloud/docs/alerting/notifications/agent-dispatched-notifications/syslog

### Notify maintainers

@RaitoBezarius

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.git.3acb5c4264c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(patrik): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272702
