From: "AyushmaanAggarwal" <AyushmaanAggarwal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tailscale: Systemd masks tailscale.service
Date: Sat, 05 Apr 2025 00:33:20 +0000
Message-ID: <396157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396157
X-GitHub-Login: AyushmaanAggarwal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After upgrading on April 1st, tailscale stopped working as the systemd service file became masked(and unable to manually unmask due to the nature of nixos read only filesystem). 

### Steps to reproduce

Upgrade to tailscale on nixos-unstable after April 1st
Run `tailscale status` and `systemctl list-unit-files | grep tailscale`
Observe that tailscale.service is masked


### Expected behaviour

Tailscale is supposed to run

### Screenshots

_No response_

### Relevant log output

```console
$ systemctl list-unit-files | grep tailscale
tailscaled.service                          masked          ignored
$ tailscale status                          
failed to connect to local tailscaled; it doesn't appear to be running (sudo systemctl start tailscaled ?)
```

### Additional context

If I roll back to a older generation before April 1st or rebuild using the stable version of tailscale, tailscale works without issue. Rebuilding a old nixos configuration with new packages has the same masking issue. This issue could be due to commit 374e6bc on April 1st which was a mass reformatting of all nix files

### System metadata

//cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250402.2c8d3f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source`

### Notify maintainers

@martinbaillie @06kellyjac @mfrw @pyrox0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396157
