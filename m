From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pythonPackages.pygame-ce (meson-python dep needs to be relaxed)
Date: Sun, 09 Feb 2025 00:27:04 +0000
Message-ID: <380501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380501
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build nixpkgs\#python3Packages.pygame-ce` (requires flakes)
OR
`nix-build '<nixpkgs>' -A python3Packages.pygame-ce`

Can't currently reproduce on macOS - `timidity` transitive dependency is blocked by #380436. However, with #380440, I can reproduce this error.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/288087244

### Relevant log output
```console
[…]
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Using UNIX configuration...

/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh: line 1: dpkg-architecture: command not found

Hunting dependencies...
SDL     : found 2.30.11
FONT    : found
IMAGE   : found
MIXER   : found
SCRAP   : found
PORTMIDI: found
PORTTIME: found
FREETYPE: found 26.2.20

If you get compiler errors during install, double-check
the compiler flags in the "Setup" file.

no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
	meson-python<=0.16.0
```
### Additional context

This seems to be a result of `pythonPackages.meson-python` getting bumped to 0.17.1 while pygame-ce is still listing `meson-python<=0.16.0` in its `pyproject.toml`. Adding another replacement to the `substituteInPlace pyproject.toml` command that strips the version number requirement out seems to work.

**Edit**: [Upstream `pygame-ce` seems to have bumped the `meson-python` version number on their end](https://github.com/pygame-community/pygame-ce/commit/acd00e9ccc21e1c0bd36fb60212c0cd2c3d01722), but it hasn't made it into a stable release yet.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-49-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/home/rhys/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

`pygame-ce`: @pbsds
`meson-python`: @doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/380501
