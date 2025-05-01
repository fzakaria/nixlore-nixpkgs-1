From: "ettom" <ettom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: switch fails in bastion-host scenario
Date: Thu, 01 May 2025 11:06:07 +0000
Message-ID: <403282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403282
X-GitHub-Login: ettom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Currently, when used with `--target-host` and `--build-host`, nixos-rebuild-ng runs `nix copy` on the local host with `--from` and `--to` set. This is somewhat unintuitive and breaks the "bastion host" workflow where the local machine does not have direct ssh access to the target host. As far as I understand, even if the local machine _does_ have the access, this may still slow the rebuild down considerably as now the local machine will act as a proxy. It would be more optimal to have the builder host directly copy to the target host.

So currently, `nixos-rebuild-ng` does something like `nix copy --from ssh://<builder> --to ssh://<target>`. A better approach would to be to do this: `ssh <builder> -- nix copy --to ssh://<target>`.

Considering that many users are likely doing their development on laptops which are possibly connected to Wi-Fi and that build servers sit on faster, wired networks, this seems like a reasonable default. Coupled with SSH agent forwarding, there is no need for extra keys on the build host.

### Steps to reproduce

1. Run `nixos-rebuild-ng` with `--target-host` and `--builder-host`, where the target is only reachable from the builder and not from the local machine
2. Observe failure

### Expected behaviour

No failure

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.22, NixOS, 24.11 (Vicuna), 24.11.20250428.330d0a4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xcyzpa1jx529h82p01bfhkgwp4v5m7a6-source

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403282
