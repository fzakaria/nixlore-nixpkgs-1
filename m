From: "awebeer256" <awebeer256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/starship: doesn't put binary in PATH
Date: Sun, 09 Feb 2025 05:11:58 +0000
Message-ID: <380540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380540
X-GitHub-Login: awebeer256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When adding starship to my system config by enabling the program, the starship binary doesn't get added to my `PATH`.

### Steps to reproduce

1. Add `programs.starship.enable = true;` to your system config, and `nixos-rebuild switch`.
2. Try to run `starship bug-report`. I get this:
```
The program 'starship' is not in your PATH. You can make it available in an
ephemeral shell by typing:
  nix-shell -p starship
```
3. Now remove `programs.starship.enable = true;` and instead just add the package directly:
```
packages = [
  # ...
  starship
  # ...
];
```
4. `nixos-rebuild switch`, then try `starship bug-report` again. Now it works.

### Expected behaviour

Both ways of adding starship to your system should add the binary to `PATH`.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
fetching path input 'path:/nix/store/5bni29qxcvbqygs8asgzd7gf5vvrs6ay-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 24.11 (Vicuna), 24.11.20250206.f5a32fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: <snip SO MANY>
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/af01sq1rbshb0prpd7jf35l0a7dcvgzi-lix-2.91.1/share`
 - channels(root): `"nixos-23.11, nixos-small-23.11-small, nixos-unstable, nixos-unstablesmall"`
 - channels(user): `""`
 - nixpkgs: `/nix/store/5bni29qxcvbqygs8asgzd7gf5vvrs6ay-source`

# Channels don't matter since I'm using flakes
```
### Notify maintainers

@danth @davidtwco @Br1ght0ne @Frostman
---
**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380540
