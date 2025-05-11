From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git: Undeclared dependency on the cacert package
Date: Sun, 11 May 2025 11:56:12 +0000
Message-ID: <406157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406157
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The `git` package has an undeclared dependency on the `cacert` package. If you explicitly install `git`, but you don’t explicitly install `cacert`, then you won’t be able to use HTTPS to clone repositories.

### Steps to reproduce

1. Create an new file named `default.nix`.
1. Put this Nix expression inside `default.nix`:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "08ed87ccc6a3467c00413db3bd394a6c7682efef";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "0i3p4kwcvf3rmlmr8ld28vpsf3fx7kig5a5ykc3m02diqwh8bl1c";
      };
      pkgs = import nixpkgsTarball { };
    in
    pkgs.runCommandWith
      {
        name = "git-clone-test";
        derivationArgs = {
          nativeBuildInputs = [
            pkgs.git
            # Uncomment this next line to workaround the bug:
            #pkgs.cacert
          ];
          outputHash = "sha256-A7ogTlDRJuRnTABeBNguhMITZngK8fQ71Uo3gWtqs0A=";
        };
      }
      ''
        git clone https://github.com/octocat/Hello-World.git
        cd Hello-World
        git switch --detach 7fd1a60b01f91b314f59955a4e4d4e80d8edf11d
        cat README > "$out"
      ''
    ```
1. Change directory into the directory that contains `default.nix` by running this command:

    ```
    cd <path-to-dir-that-contains-default.nix>
    ```
1. Try to build that Nix expression by running this command:

    ```
    nix-build --check
    ```
### Expected behaviour

That Nix expression builds successfully.

### Screenshots

_No response_

### Relevant log output
```console
Cloning into 'Hello-World'...
fatal: unable to access 'https://github.com/octocat/Hello-World.git/': SSL certificate problem: unable to get local issuer certificate
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4, NixOS, 24.11 (Vicuna), 24.11.717608.bf3287dac860`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

- @primeos
- @wmertens
- @globin
- @kashw2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406157
