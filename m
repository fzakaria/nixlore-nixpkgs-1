From: "Bee-Mar" <Bee-Mar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenROAD fails to build
Date: Sat, 22 Mar 2025 20:50:04 +0000
Message-ID: <392198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392198
X-GitHub-Login: Bee-Mar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

unstable

### Describe the bug

OpenROAD fails to build using the most recent commit associated with the Nix build recipe, but the prior commit works.

Fails: https://github.com/NixOS/nixpkgs/commit/080f7e9b06ff531439ff78385f97f5e0d8fa2bfa
Works: https://github.com/NixOS/nixpkgs/commit/a846ccc8806b0c12d9c73b30815e67e5d3621bd3

### Steps to reproduce

In my case, I'm using Devbox to manage the project environment and the steps to reproduce are below. This is not a Devbox issue as I can also reproduce the issue with other Nix-centric tools.

```sh
nix-shell -p devbox
mkdir -p /tmp/openroad/{works,fails}
cd /tmp/openroad

# manually copy the works/devbox.json from below into the "works" directory
# manually copy the fails/devbox.json from below into the "fails" directory

devbox install -c works
devbox install -c fails
```

`works/devbox.json`

```json
{
  "packages": [
    "github:nixos/nixpkgs/a846ccc8806b0c12d9c73b30815e67e5d3621bd3#openroad"
  ]
}
```

`fails/devbox.json`

```json
{
  "packages": [
    "github:nixos/nixpkgs/080f7e9b06ff531439ff78385f97f5e0d8fa2bfa#openroad"
  ]
}
```

The build process should fail for the `fails/devbox.json` and the build process should succeed for the `works/devbox.json`

### Expected behaviour

The build process should fail for the fails/devbox.json and the build process should succeed for the works/devbox.json

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```sh
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/zlgykw2cwbyh9g5axsr11l1qfm3azwsp-nix-info
copying path '/nix/store/zlgykw2cwbyh9g5axsr11l1qfm3azwsp-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-19-generic, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs` 
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/392198
