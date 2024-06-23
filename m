From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard service does not have an option for a config file
Date: Sun, 23 Jun 2024 12:20:10 +0000
Message-ID: <321950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321950
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
wireguard supports configuration files but with the wireguard service some config options are missing like `DNS` in the `[Interface]` section. This means that with my current setup, the DNS server is running on 127.0.0.53 (systemd-resolved) but obviously can't be reached from inside the network namespace i set wireguard up to run in.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `sudo ip netns add tun0`
2. run wireguard service with `interfaceNamespace = "tun0";` option
3. `sudo ip netns exec tun0 nslookup …` -> `;; communications error to 127.0.0.53#53: connection refused`

### Expected behavior
A configFile option and/or extraConfig option exists for the wireguard service and there should be a dns option for the wireguard service.

### Notify maintainers

@stuebinm @jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.11 (Vicuna), 24.11.20240620.d603719`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xfpiyfgf6y30fxk5ngv0cjn474qfr3sj-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321950
