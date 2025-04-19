From: "HiImKobeAnd" <HiImKobeAnd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Readeck: Service fails when trying to open config file
Date: Sat, 19 Apr 2025 10:58:07 +0000
Message-ID: <400044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400044
X-GitHub-Login: HiImKobeAnd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When trying to serve Readeck either with the service or in the terminal it fails. It throws an error: `ERROR: open /nix/store/...-readeck.toml: read-only file system`. This is the configuration file created by using Readecks settings option. 

### Steps to reproduce

With service 
1. Enable Readeck as a service and add a port to the settings option.
2. Rebuild.
3. Readeck service fails to start.
4. Run `readeck serve -config /nix/store/...-readeck.toml`
5. Readeck fails to serve.

### Expected behaviour

Readeck serves a http server as a systemd service.

### Screenshots

_No response_

### Relevant log output

```console
readeck[8663]: ERROR: open /nix/store/y8gjhrni95qrqdg2rq4ykwjwcv8d5gzr-readeck.toml: read-only file system
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250402.2c8d3f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos-24.11, nixos-wsl"`
 - nixpkgs: `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source`

### Notify maintainers

@JulienMalka 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/400044
