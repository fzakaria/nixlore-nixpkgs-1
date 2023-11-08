From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor: [warn] Failed to open GEOIP file /nix/store/ikmb0w7z22iw7w1ra9dszr6aip1yq390-tor-0.4.8.7/share/tor/geoip.
Date: Wed, 08 Nov 2023 11:49:48 +0000
Message-ID: <266250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266250
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running Tor with a torrc that mandates Nodes in a certain country fails because Tor can't access its `geoip` file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `tor` with a torrc like 
```
StrictNodes 1
ExitNodes {ch}
```
2. see error output `[warn] Failed to open GEOIP file /nix/store/ikmb0w7z22iw7w1ra9dszr6aip1yq390-tor-0.4.8.7/share/tor/geoip.` and failure of Tor to connect

### Expected behavior
Tor uses its [own](https://raw.githubusercontent.com/torproject/tor/main/src/config/geoip) `geoip` file without custom configuration.

### Notify maintainers

@thoughtpolice @joachifm @prusnak 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.0, NixOS, 23.11 (Tapir), 23.11pre544052.85f1ba3e5167`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266250
