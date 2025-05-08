From: "hrdl-github" <hrdl-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/stalwart-mail: systemd service conflicts with postfix
Date: Thu, 08 May 2025 12:59:15 +0000
Message-ID: <405233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405233
X-GitHub-Login: hrdl-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

336232debdc9 packaged the upstream systemd service file, which declares a conflict with other services, including `postfix`: https://github.com/stalwartlabs/mail-server/blob/f19d25e8a56fbf5bfe631953d07950969a1fba2f/resources/systemd/stalwart-mail.service

When activating a new configuration this usually results in `stalwart-mail` being started and e.g. `postfix` being stopped without clear indication as to why.

### Steps to reproduce

1. Configure both `postfix` and a `stalwart-mail` without enabling `smtp` or `submission` for the latter.
2. Activate the resulting configuration

### Expected behaviour

Don't conflict on systemd-level

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.89, NixOS, 24.11 (Vicuna), 24.11.717738.1d3aeb5a193b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@happysalada @onny @pacien 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405233
