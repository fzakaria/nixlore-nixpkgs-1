From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden-cli: No native build was found for platform=linux arch=x64 runtime=node abi=115 uv=1 libc=glibc node=20.18.3
Date: Mon, 17 Mar 2025 21:53:50 +0000
Message-ID: <390777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390777
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Any operation that involves unlocking the Bitwarden Vault with the "master" password (`bw unlock`, `bw list items --search ...`) fails with:
```
No native build was found for platform=linux arch=x64 runtime=node abi=115 uv=1 libc=glibc node=20.18.3
    loaded from: /nix/store/cyzz8f0yissb3gdkc8181h8db1lpil25-bitwarden-cli-2025.1.3/lib/node_modules/@bitwarden/clients/node_modules/argon2
```

### Steps to reproduce

On a system with:
```nix
  environment.systemPackages = (with pkgs; [
    bitwarden-cli
  ];
```

Where you ran `bw login` before and where `bw unlock` used to work, run:
```
❯ bw unlock
? Master password: [hidden]
No native build was found for platform=linux arch=x64 runtime=node abi=115 uv=1 libc=glibc node=20.18.3
    loaded from: /nix/store/cyzz8f0yissb3gdkc8181h8db1lpil25-bitwarden-cli-2025.1.3/lib/node_modules/@bitwarden/clients/node_modules/argon2
```

### Expected behaviour

Unlocking succeeds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`

### Notify maintainers

@dotlambda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390777
