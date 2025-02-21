From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gcc-14 for cross due to broken symlink
Date: Fri, 21 Feb 2025 12:15:46 +0000
Message-ID: <383914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383914
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`$ nix build github:SFrijters/nix-qemu-esp32c3-rust-example/ae1e1b55fda0dd164dab4ffb8fa0583a1a90bf51`


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[ ... long build process ... ]
       > ERROR: noBrokenSymlinks: the symlink /nix/store/9ywxvlz7k7r7iprnprjx24kxb7p5cn1d-x86_64-unknown-linux-gnu-nolibc-gcc-14-20241116/x86_64-unknown-linux-gnu/lib64 points to a missing target: /nix/store/9ywxvlz7k7r7iprnprjx24kxb7p5cn1d-x86_64-unknown-linux-gnu-nolibc-gcc-14-20241116/x86_64-unknown-linux-gnu/lib
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

### Additional context

Breakage happened between nixpkgs 8ff3eb73e6d4ba8d3d55eb633cb8e5ed69916b44 and 16e2dee55406db4200a90719de9aa54e8d7294ca.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2, NixOS, 25.05 (Warbler), 25.05.20250217.b05ebaa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(frijters): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`
```

### Notify maintainers

@K900 Probably something that could be fixed with a followup to https://github.com/NixOS/nixpkgs/pull/378569 / https://github.com/NixOS/nixpkgs/pull/380298 ?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383914
