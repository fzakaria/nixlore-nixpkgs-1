From: "gabdst" <gabdst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.tailscale: tailscaled-autoconnect.service fails with extraUpFlags --login-server
Date: Thu, 17 Apr 2025 20:43:25 +0000
Message-ID: <399578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399578
X-GitHub-Login: gabdst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

`tailscaled-autoconnect.service` fails with extraUpFlags  `--login-server string`
Same error is expected with other two words flags such as `--hostname string`, `--exit-node string`.
The example `--ssh` flag works.

### Steps to reproduce

```
services.tailscale= {
	enable=true;
	openFirewall=true;
	authKeyFile = "/run/secrets/tailscale_key";
	extraUpFlags= ["--login-server https://example.com"];
};
```

### Expected behaviour

`tailscaled-autoconnect.service` running

### Screenshots

_No response_

### Relevant log output

```console
`journalctl -xeu tailscaled-autoconnect.service` output:

Apr 17 21:52:41 nixos systemd[1]: Starting tailscaled-autoconnect.service...
...
Apr 17 21:52:41 nixos tailscaled-autoconnect-start[2821]: flag provided but not defined: -login-server https://example.com
...
Apr 17 21:52:41 nixos systemd[1]: Failed to start tailscaled-autoconnect.service.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.715216.1546c45c5386`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers


@mbaillie
@mfrw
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
GitHub: https://github.com/NixOS/nixpkgs/issues/399578
