From: "l-catallo" <l-catallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pulumi
Date: Wed, 29 Jan 2025 18:25:33 +0000
Message-ID: <377789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377789
X-GitHub-Login: l-catallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

- Add the `pulumi` package to the `environment.systemPackages` list in `/etc/nixos/configuration.nix`
  ```nix
  {config, lib, pkgs, ...}:

  {
    environment.systemPackages = with pkgs; [
      pulumi
    ]
  }
  ```
- Run `sudo nixos-rebuild switch`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/286480719

### Relevant log output

```console
...
building '/nix/store/0nxihqa0z56s56svq912hp3jv6p3km6r-pulumi-3.122.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/8ivlsqblr4r2z3317r7lscxvbp9hbmmv-pulumi
source root is pulumi/pkg
Running phase: patchPhase
applying patch /nix/store/928ny7w2l22jva8i0wpfjpckjijzx5dm-6dba7192d134d3b6f7e26dee9205711ccc736fa7.patch
patching file cmd/pulumi/new_ai_test.go
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./authhelpers
Building subPackage ./backend
Building subPackage ./backend/display
Building subPackage ./backend/display/internal/terminal
Building subPackage ./backend/filestate
Building subPackage ./backend/httpstate
Building subPackage ./backend/httpstate/client
Building subPackage ./backend/state
Building subPackage ./cmd/pulumi
# github.com/pulumi/pulumi/pkg/v3/cmd/pulumi
link: github.com/pgavlin/text/internal/bytealg: invalid reference to internal/bytealg.MaxLen
error: builder for '/nix/store/0nxihqa0z56s56svq912hp3jv6p3km6r-pulumi-3.122.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/mfj8hyfdvz08xw6lz9zxh8vw2rxk3q27-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ali9kpjlawkbqf0lr9jwmvp6xc7n9zmc-nixos-system-nixos-24.11.713387.107d5ef05c0b.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.713387.107d5ef05c0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@Trundle 
@veehaitch 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377789
