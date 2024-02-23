From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Newsboat requires Rosetta (Intel emulation) on aarch64-darwin
Date: Fri, 23 Feb 2024 22:57:14 +0000
Message-ID: <291013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291013
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In order to install the [newsboat package](https://search.nixos.org/packages?channel=unstable&show=newsboat&from=0&size=50&sort=relevance&type=packages&query=newsboat) from nixpkgs on Darwin, Rosetta must be enabled. If not, a build failure occurs (in this snippet I was trying older branches of nixpkgs -- but the same issue happens with nixpkgs-unstable):

```
❯ nix shell github:nixos/nixpkgs/release-23.05#newsboat
error: builder for '/nix/store/7kcayxwk8khycxw1agmcyfm9vpsqpw4s-bootstrap-tools.drv' failed with exit code 71;
       last 1 log lines:
       > sandbox-exec: execvp() of '/nix/store/0ihnd9fxych0030mxhg50pz0fivzpmmq-sh' failed: Bad CPU type in executable
       For full logs, run 'nix log /nix/store/7kcayxwk8khycxw1agmcyfm9vpsqpw4s-bootstrap-tools.drv'.
error: 1 dependencies of derivation '/nix/store/9kk68yl715mmrg38zd9gc7zpr9qhnm6b-0001-enable-cross-compilation.patch.drv' failed to build
error: 1 dependencies of derivation '/nix/store/688ci29zdwvp83l4r3835lhmwblkcyvq-025899b7b3593dedb0c681e689e57c0e7bbd9b80.patch.drv' failed to build
...
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attempt to install newsboat from nixpkgs on M1 Mac without Rosetta enabled
2. Observe failure


### Expected behavior
The `aarch64-darwin` app should be able to be built without Rosetta. Or Rosetta should be turned on as part of the installation perhaps.

### Additional context

I'll try to see if I can figure out how to fix the build (after I figure out how to uninstall Rosetta :smile:) and submit a PR

### Notify maintainers

@dotlambda
@nicknovitski

### Metadata

```console
❯ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291013
