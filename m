From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patchShebangs: patchShebangs breaking the wrapped script on 24.11
Date: Sat, 12 Apr 2025 04:06:00 +0000
Message-ID: <398060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398060
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When patching the shebangs in Authentik there seems to be an issue where the upstream shebang:

https://github.com/goauthentik/authentik/blob/210fbb0067f96890da2d68e20f837f1e82b13302/lifecycle/ak#L1

Turns into something that does not run.

### Steps to reproduce

```nix
nix shell github:NixOS/nixpkgs/nixos-24.11#authentik --command sh -c 'head -n 1 $(command -v .ak-wrapped)'
```

This prints:

```bash
#!/nix/store/9m68vvhnsq5cpkskphgw84ikl9m6wjwp-coreutils-9.5/bin/env -S /nix/store/8vpg72ik2kgxfj05lc56hkqrdrfl8xi9-bash-5.2p37/bin/bash bash
```

Which in turn causes (due to the duplicate *bash* at the end):

```text
/run/current-system/sw/bin/bash: /run/current-system/sw/bin/bash: cannot execute binary file
```

### Expected behaviour

shebangs get correctly patched and are runnable

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This seems to have affected *master* too and was patched there, should only need a backport I think, I'll be testing this shortly.

- #378221

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.84, NixOS, 24.11 (Vicuna), 24.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/2nylpd0vhmgadq9b0w1l823mbab652ji-lix-2.93.0-dev/share`
 - nixpkgs: `/nix/store/w26qns8kwy0fvcaa54p5wbz8fhbn2lwh-source`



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
GitHub: https://github.com/NixOS/nixpkgs/issues/398060
