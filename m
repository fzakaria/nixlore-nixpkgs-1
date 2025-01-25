From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_rpi4.kernel for zfs or any kernel with overrides
Date: Sat, 25 Jan 2025 22:44:23 +0000
Message-ID: <376820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376820
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

At nixpkgs 825479c345a7f806485b7f00dbe3abb50641b083 the rebuild on my Raspberry Pi 4 fails with the log shown below.

This is after https://github.com/NixOS/nixpkgs/pull/375165 fixed a previous issue; my last succesful build was at 5df43628fdf08d642be8ba5b3625a6c70731c19c. No other changes to the system were made, therefore I consider this a regression.

Bisecting is a pain befause of the other issue mentioned above and various eval related errors that I encountered while trying to bisect that problem.

Curiously the Hydra job or a local `nix build .#linux_rpi4` works, but the system rebuild fails. I'm using nixos-hardware and zfs (which got an update to 2.3.0), but I don't know how this modifies the kernel from the default or why it would trigger this particular error. Both Hydra and the failing job report the same config `/nix/store/1x4jws1ryihkwglc1h7l0nxzi8l4wah9-linux-config-6.6.51-stable_20241008`.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
linux-rpi> Error: modDirVersion 6.6.51 specified in the Nix expression is wrong, it should be: 6.6.51-v8
error: builder for '/nix/store/yci031nx4nrbjci582p2baf1a57lrdgv-linux-rpi-6.6.51-stable_20241008.drv' failed with exit code 1
```

Additionally, it seems some things added in the override in pkgs/os-specific/linux/kernel/linux-rpi.nix are missing (e.g. `postConfigure`, which removes the -v(n) suffix), when diffing the `env-vars` file in my failing build and the succesful build.


### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/376820
