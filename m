From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Comparison of nixpkgs.hostPlatform to nixpkgs.buildPlatform is flawed
Date: Mon, 01 Jan 2024 04:04:15 +0000
Message-ID: <278001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278001
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

When a nixos configuration has `nixpkgs.hostPlatform` and `nixpkgs.buildPlatform` both set to the same string, the module defined [here](https://github.com/nixos/nixpkgs/blob/2b8295bf1e4be78b062e558bcf3b6abcb928466c/nixos/modules/misc/nixpkgs.nix#L75) always determines that the system is cross-compiled, even when it should not be.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Make a nixos config with the example configuration:
```nix
{ nixpkgs.hostPlatform = "x86_64-linux"; nixpkgs.buildPlatform = "x86_64-linux"; }
```
3. Try building and notice that the entire world gets rebuilt since it tries to build cross-compilation toolchains

### Expected behavior
A clear and concise description of what you expected to happen.

I would expect that the module would determine I am not cross-compiling the nixos system and build accordingly.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20231231.48d59d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/4pxqlm2rwq6j6di78q178602jfnx2mys-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278001
