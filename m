From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: goModules using go workspaces with Go >= 1.22
Date: Tue, 26 Mar 2024 05:22:46 +0000
Message-ID: <299096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299096
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build github:NixOS/nixpkgs?rev=c726225724e681b3626acc941c6f95d2b0602087#talosctl.goModules --rebuild`
2. Build fails.

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/61c5gd4ifwiscggmksrgvcphaj2xslb8-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
go: 'go mod vendor' cannot be run in workspace mode. Run 'go work vendor' to vendor the workspace or set 'GOWORK=off' to exit workspace mode.
```
### Additional context

Starting with Go 1.22, `go mod vendor` fails when `go.work` is present and workspace mode is not explicitly disabled with `GOWORK=off` ([upstream change](https://github.com/golang/go/issues/60056)). The affected packages already set `GOWORK=off`, but this is not passed down when building the goModules dependency.

As goModules is a fixed-output derivation, builds aren't failing in Hydra yet.

Affected packages (listed with a rudimentary `grep -rF GOWORK` and build confirmed to fail):
  - oneshot
  - opcr-policy
  - pop
  - talosctl
  - glauth
  - mcap-cli

Builds seem to succeed with Go 1.21, and `overrideModAttrs = _: { env.GOWORK = "off"; };` also fixed the build, tested on talosctl.

### Notify maintainers

Not sure who to ping, going with `pkgs/build-support/go` codeowners:
@kalbasit @Mic92 @zowoq

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.10, NixOS, 23.11 (Tapir), 23.11.20240322.56528ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/cp5s6lac68bzypgc1chl8c0ss3rqxi27-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299096
