From: "0poss" <0poss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages.eio_main: Unable to build without `ocamlPackages.uring` on linux and cannot override.
Date: Tue, 14 Jan 2025 22:39:17 +0000
Message-ID: <373872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373872
X-GitHub-Login: 0poss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

On a linux kernel with `io_uring` disabled, or even without `io_uring` at all (`CONFIG_IO_URING=n`), building `ocamlPackages.eio_main` fails because the `checkPhase` of `ocamlPackages.uring` naturally fails without `io_uring`. 

However I cannot seem to figure out how to build `ocamlPackages.eio_main` even by override the package which seems to have no effect at all; since `ocamlPackages.eio_main` depends on `ocamlPackages.eio_linux` (which itself depends on `ocamlPackages.uring` when `stdenv.hostPlatform.isLinux` is `true` (see [here](https://github.com/NixOS/nixpkgs/blob/67e9c880898889470f153157a96b595e758167fc/pkgs/development/ocaml-modules/eio/main.nix#L27-L29)), I have tried the following overlay:
```nix
                nixpkgs.overlays = [
                  (self: super: {
                    ocamlPackages = super.ocamlPackages // {
                      eio_main = builtins.trace "eio_main" (
                        super.ocamlPackages.eio_main.override (old: {
                          stdenv = old.stdenv // {
                            hostPlatform.isLinux = false;
                          };
                        })
                      );
                    };
                  })
                ];
```
However, this also results in the `ocamlPackages.uring` being built when running `nix build nixpkgs#ocamlPackages.eio_main`.

There should be a simple way to override the automatic dependency of `ocamlPackages.eio_main` to `ocamlPackages.eio_linux`.

### Steps to reproduce

1. Add the following to your NixOS configuration:
    ```nix
      boot.kernelPatches = [ {
        name = "kconfig-disable-io-uring";
        patch = null;
        extraConfig = ''
                IO_URING n
              '';
        } ];
    ```
2. Rebuild your system.
3. Run `nix build nixpkgs#ocamlPackages.eio_main`.

### Expected behaviour

It should be trivial to override the behaviour of `ocamlPackages.eio_main` depending on `ocamlPackages.eio_linux`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 24.11 (Vicuna), 24.11.20250110.1dab772`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/ynjyhwksmz6rxipx3r0h8gyj42lvd4ak-source`

### Notify maintainers

@toastal 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/373872
