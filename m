From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gatus: missing CAP_NET_RAW privileges
Date: Wed, 11 Jun 2025 15:29:24 +0000
Message-ID: <415877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415877
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`gatus` needs `CAP_NET_RAW` for `icmp://` hosts/ping checks

see: https://github.com/prometheus-community/pro-bing#linux  
`gatus` sets `pinger.SetPrivileged(true)` on all platforms, except macOS

### Steps to reproduce

- add an endpoint using icmp:// to config, e.g.

```
{
    name = "oci1"
    url = "icmp://oci1.girl.pp.ua/";
    conditions = [
      "[CONNECTED] == true"
    ];
}
```

### Expected behaviour

ping should succeed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

add to service to config to fix:
```
AmbientCapabilities = "CAP_NET_RAW";
CapabilityBoundingSet = "CAP_NET_RAW";
NoNewPrivileges = true;
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.3, NixOS, 25.11 (Xantusia), 25.11.20250603.c2a0396`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nixos/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nixos/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nixos/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nixos/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/iyvii9g1sz7pxszrii5y5b1x0lw15q67-lix-2.93.0/share`
 - nixpkgs: `/nix/store/1zw47fx5h4x65n914j4b9iz0j3v17aw0-source`


### Notify maintainers

@undefined-moe 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415877
