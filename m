From: "dio-rz" <dio-rz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: typstPackages.shiroa: shiroa CLI not being installed
Date: Thu, 05 Jun 2025 04:17:57 +0000
Message-ID: <414134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414134
X-GitHub-Login: dio-rz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I'm reporting an issue encountered when installing the `shiroa` Typst package through Home Manager. While the package installs without explicit errors, the `shiroa` CLI command is not available, indicating its binary is not being properly fetched or installed into the system's PATH.

### Steps to reproduce

I've attempted two declaration methods in my Home Manager configuration:

1.  Directly adding `typstPackages.shiroa`:

    ```nix
    typst
    typstPackages.shiroa
    ```

2.  Including it within `typst.withPackages`:

    ```nix
    (typst.withPackages (ps: [
      ps.shiroa
    ]))
    ```

In both cases, installation completes without warnings or errors, but the `shiroa` command remains inaccessible in my shell. 

### Expected behaviour

I should be able to use the `shiroa` command in my shell

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

*EDIT:* I've been able to install it temporarily with
```nix
  (pkgs.runCommand "shiroa" {
    src = pkgs.fetchzip {
      url = "https://github.com/Myriad-Dreamin/shiroa/releases/download/v0.3.0/shiroa-x86_64-unknown-linux-gnu.tar.gz";
      sha256 = "sha256-5T9xZRVritz+mq+nrD2/FXwQKjPEtrXVlbMEh9mwH5w=";
    };
  } ''
    mkdir -p $out/bin
    cp $src/shiroa $out/bin/
    chmod +x $out/bin/shiroa
  '')
```
Any improvement on the declaration is welcome 😃.

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.11 (Xantusia), 25.11.20250518.292fa7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/wkjmkjrfr9ik1blw8zmv9g5xjl412py8-source`

### Notify maintainers

@cherrypiejam (thanks for including the packages for Typst, much appreciated!)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414134
