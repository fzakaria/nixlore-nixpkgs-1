From: "goiabae" <goiabae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnucobol
Date: Mon, 16 Jun 2025 01:01:36 +0000
Message-ID: <417106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417106
X-GitHub-Login: goiabae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Attempt to use gnucobol inside a `nix develop` shell fails, when using the unstable version.

The flake.nix:
``` nix
{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, ... }:
    let pkgs = import nixpkgs { system = "x86_64-linux"; }; in
    {
      devShells.x86_64-linux = {
        cobol = pkgs.callPackage ./shell.nix {};
      };
    };
}

```
And the shell.nix:
``` nix
{ pkgs ? import <nixpkgs> {} }:
with pkgs; mkShell {
  buildInputs = with pkgs; [
    gnucobol
  ];
}
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

[first job to fail](https://hydra.nixos.org/build/296145186)

### Relevant log output
```console
error: builder for '/nix/store/v85nik7xq4ppnqkgs9rvsa5para7qjph-gnucobol-3.2.drv' failed with exit code 2;
       last 25 log lines:
       > make[4]: Entering directory '/build/gnucobol-3.2/doc'
       > make[4]: Nothing to be done for 'install-exec-am'.
       >  /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/mkdir -p '/nix/store/byqirhmwk0naz7zb10bra0mk1xnnz9p9-gnucobol-3.2-bin/share/info'
       >  /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/install -c -m 644 ./gnucobol.info '/nix/store/byqirhmwk0naz7zb10bra0mk1xnnz9p9-gnucobol-3.2-bin/share/info'
       >  install-info --info-dir='/nix/store/byqirhmwk0naz7zb10bra0mk1xnnz9p9-gnucobol-3.2-bin/share/info' '/nix/store/byqirhmwk0naz7zb10bra0mk1xnnz9p9-gnucobol-3.2-bin/share/info/gnucobol.info'
       > make[4]: Leaving directory '/build/gnucobol-3.2/doc'
       > make[3]: Leaving directory '/build/gnucobol-3.2/doc'
       > make[2]: Leaving directory '/build/gnucobol-3.2/doc'
       > Making install in tests
       > make[2]: Entering directory '/build/gnucobol-3.2/tests'
       > Making install in cobol85
       > make[3]: Entering directory '/build/gnucobol-3.2/tests/cobol85'
       > make[4]: Entering directory '/build/gnucobol-3.2/tests/cobol85'
       > make[4]: Nothing to be done for 'install-exec-am'.
       > make[4]: Nothing to be done for 'install-data-am'.
       > make[4]: Leaving directory '/build/gnucobol-3.2/tests/cobol85'
       > make[3]: Leaving directory '/build/gnucobol-3.2/tests/cobol85'
       > make[3]: Entering directory '/build/gnucobol-3.2/tests'
       > make[4]: Entering directory '/build/gnucobol-3.2/tests'
       > make[4]: Nothing to be done for 'install-exec-am'.
       > make[4]: Nothing to be done for 'install-data-am'.
       > make[4]: Leaving directory '/build/gnucobol-3.2/tests'
       > make[3]: Leaving directory '/build/gnucobol-3.2/tests'
       > make[2]: Leaving directory '/build/gnucobol-3.2/tests'
       > make[1]: Leaving directory '/build/gnucobol-3.2'
       For full logs, run:
         nix log /nix/store/v85nik7xq4ppnqkgs9rvsa5para7qjph-gnucobol-3.2.drv
error: 1 dependencies of derivation '/nix/store/lf86xachq5sxqff1cvk87wzh4il09azl-nix-shell-env.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250605.4792576`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - channels(goiabae): `""`
 - nixpkgs: `/nix/store/0sg4h9ihh33mpg0lsc8idsir4zb9p2xj-source`

### Notify maintainers

@lovesegfault  @techknowlogick  @kiike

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417106
