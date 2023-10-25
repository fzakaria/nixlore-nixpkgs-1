From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fail2ban error "name 'null' is not defined"
Date: Wed, 25 Oct 2023 20:31:36 +0000
Message-ID: <263433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263433
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am running the latest NixOS unstable (flake setup) and when I try to rebuild switch, fail2ban does not start. Systemd reported an error ```"name 'null' is not defined"```.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to latest NixOS unstable with fail2ban module in configuraiton.nix (```services.fail2ban.enable = true;```)
2. As root run ```cd /etc/nixos/ && nix flake update && nixos-rebuild switch```
### Expected behavior
Fail2ban will start

### Screenshots

### Additional context
```
Oct 25 13:21:23 nixos fail2ban-server[1001]: 2023-10-25 13:21:23,028 fail2ban.configreader   [1001]: WARNING 'allowipv6' not defined in 'Definition'. Using de>
Oct 25 13:21:23 nixos fail2ban.server[1001]: INFO --------------------------------------------------
Oct 25 13:21:23 nixos fail2ban.server[1001]: INFO Starting Fail2ban v1.0.2
Oct 25 13:21:23 nixos fail2ban.observer[1001]: INFO Observer start...
Oct 25 13:21:23 nixos fail2ban.database[1001]: INFO Connected to fail2ban persistent database '/var/lib/fail2ban/fail2ban.sqlite3'
Oct 25 13:21:23 nixos fail2ban.jail[1001]: INFO Creating new jail 'sshd'
Oct 25 13:21:23 nixos fail2ban.jail[1001]: INFO Jail 'sshd' uses systemd {}
Oct 25 13:21:23 nixos fail2ban.jail[1001]: INFO Initiated 'systemd' backend
Oct 25 13:21:23 nixos fail2ban.filter[1001]: INFO   maxLines: 1
Oct 25 13:21:23 nixos fail2ban.filtersystemd[1001]: INFO [sshd] Added journal match for: '_SYSTEMD_UNIT=sshd.service + _COMM=sshd'
Oct 25 13:21:23 nixos fail2ban-server[1001]: Server ready
Oct 25 13:21:23 nixos fail2ban.filter[1001]: INFO   maxRetry: 3
Oct 25 13:21:23 nixos fail2ban.filter[1001]: INFO   findtime: 600
Oct 25 13:21:23 nixos fail2ban.transmitter[1001]: ERROR Command ['server-stream', [['set', 'syslogsocket', 'auto'], ['set', 'loglevel', 'INFO'], ['set', 'logt>
Oct 25 13:21:23 nixos fail2ban[1001]: ERROR NOK: ("name 'null' is not defined",)
Oct 25 13:21:23 nixos fail2ban.server[1001]: INFO Shutdown in progress...
Oct 25 13:21:23 nixos fail2ban.observer[1001]: INFO Observer stop ... try to end queue 5 seconds
Oct 25 13:21:23 nixos fail2ban.observer[1001]: INFO Observer stopped, 0 events remaining.
Oct 25 13:21:23 nixos fail2ban.server[1001]: INFO Stopping all jails
Oct 25 13:21:23 nixos fail2ban.jail[1001]: INFO Jail 'sshd' stopped
Oct 25 13:21:23 nixos fail2ban.database[1001]: INFO Connection to database closed.
Oct 25 13:21:23 nixos fail2ban.server[1001]: INFO Exiting Fail2ban
Oct 25 13:21:23 nixos systemd[1]: fail2ban.service: Main process exited, code=exited, status=255/EXCEPTION
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263433
