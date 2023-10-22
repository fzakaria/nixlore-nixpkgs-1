From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mullvad-daemon doesn't pick up resolvconf
Date: Sun, 22 Oct 2023 06:34:31 +0000
Message-ID: <262681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262681
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm using resolvconf with mullvad. By default, mullvad ignores the resolvconf configuration, replacing `/etc/resolv.conf` by itself and putting the old contents in `/etc/resolv.conf.mullvadbackup`. `journalctl -u mullvad-daemon.service` shows
```
[talpid_core::dns][INFO] Setting DNS servers to 10.64.0.1
[talpid_core::dns::imp::static_resolv_conf][DEBUG] No DNS state backup to restore
[talpid_core::dns::imp][DEBUG] Managing DNS via /etc/resolv.conf
```
However, directly running `sudo mullvad-daemon --disable-log-to-file -v` correctly uses resolvconf.
```
[talpid_core::dns][INFO] Setting DNS servers to 10.64.0.1
[talpid_core::dns::imp][DEBUG] Managing DNS via resolvconf
```
This is because [mullvad checks the path for resolvconf](https://github.com/mullvad/mullvadvpn-app/blob/03feae48cd2832cf8460a76ccb5aa868fc52435c/talpid-core/src/dns/linux/resolvconf.rs#L44) when deciding which dns management strategy to use. If it can't be found, it uses [static_resolv_conf.rs](https://github.com/mullvad/mullvadvpn-app/blob/main/talpid-core/src/dns/linux/static_resolv_conf.rs) instead, which directly deletes/creates/restores `/etc/resolv.conf`.

This can be fixed by adding `config.networking.resolvconf.package` to the daemon's path in the unit file.
```nix
systemd.services.mullvad-daemon.path = [
  config.networking.resolvconf.package
];
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. enable mullvad with `services.unbound.enable = true`
2. enable resolvconf with `networking.resolvconf.enable = true`
3. monitor the contents of `/etc/resolv.conf`

### Expected behavior
mullvad-daemon should use resolvconf if it's enabled.

### Notify maintainers

@patricksjackson (@arcuru ?) @ymarkus

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.11 (Tapir), 23.11.20231009.f99e5f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/0axp4y6hffffs95l5865szvpcmq9g08p-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262681
