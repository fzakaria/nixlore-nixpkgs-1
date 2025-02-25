From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages: generate.sh does not work, blocking all nodePackages changes
Date: Tue, 25 Feb 2025 02:25:43 +0000
Message-ID: <384934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384934
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Running the `generate.sh` command fails with
```
❯ cd pkgs/development/node-packages && ./generate.sh
...
http 200 https://registry.npmjs.org/@types%2Festree
fetching local directory: ../../applications/editors/vscode/extensions/rust-lang.rust-analyzer/build-deps from .
Error: ENOENT: no such file or directory, open '/Users/samuelainsworth/dev/nixpkgs/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/build-deps/package.json'
```

IIUC this is currently blocking all packages upgrades and changes in `nodePackages` since `generate.sh` must be run to regenerate the node2nix manifest.

See also:
- https://discourse.nixos.org/t/wrong-relative-path-to-package-json/27277 which suggests that https://github.com/NixOS/nixpkgs/blob/0101dac274486866d251ef6c0ed46d368a0e3801/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix#L32 is at fault
- https://discourse.nixos.org/t/problems-running-node-packages-generate-sh-in-nixpkgs/26540

### Steps to reproduce

`cd pkgs/development/node-packages && ./generate.sh`

### Expected behaviour

generate.sh to work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - channels(samuelainsworth): `"darwin, home-manager, nixpkgs-23.11pre511546.844ffa82bbe2"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/samuelainsworth/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@Mic92 @kevincox @happysalada @teto @austinbutler @mweinelt 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/384934
