From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: `services.nsd`: support `reload-config`/`ExecReload`
Date: Sat, 23 Nov 2024 12:19:07 +0000
Message-ID: <358412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358412
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

- add option: `services.nsd.reloadConfig` (maps to [`reload-config: <yes or no>`](https://nsd.docs.nlnetlabs.nl/en/latest/manpages/nsd.conf.html#reload) in nsd.conf)
  - (also, maybe [`zonefiles-check: <yes or no>`](https://nsd.docs.nlnetlabs.nl/en/latest/manpages/nsd.conf.html#zonefiles)?)
- if it's enabled, allow reloading the `nsd.service` systemd unit instead of restarting it by issuing a `SIGHUP` signal
  - (this may require dropping the config file in `/etc`? so that path is stable for this to be viable for configuration changes)

@hrdinka

### Steps to reproduce
N/A

## Technical details
N/A

fetching path input 'path:/nix/store/gxchbq4f9q6kypj8bm3fn4ppcqyl2r05-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05.20241121.c0451e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nixos/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nixos/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nixos/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nixos/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fxd5sw0bdnffmv4cvpj1rl6kvpz93xqq-lix-2.91.1/share`
 - nixpkgs: `/nix/store/gxchbq4f9q6kypj8bm3fn4ppcqyl2r05-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358412
