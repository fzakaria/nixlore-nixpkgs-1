From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?openssh:_`ssh-keygen`=E2=80=99s_man_page_says_=E2=80=9Clines_Ns?= =?utf-8?q?_=3D_Ns_number=E2=80=9D_instead_of_=E2=80=9Clines=3Dnumber?= =?utf-8?q?=E2=80=9D?=
Date: Thu, 19 Jun 2025 11:46:28 +0000
Message-ID: <418140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418140
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`ssh-keygen`’s man page contains the string ` Ns ` in a bunch of places. The ` Ns ` strings look out of place. I don’t think that they should be there.

### Steps to reproduce

1. Create a file named `shell.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "3368cc4d9b541fe362fc6b64b22e279a7badad1f";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "1fvikcz5wv5j68v6560qyswqipgfhj6q5wbb9a4zxsflramq32ji";
      };
      pkgs = import nixpkgsTarball { };

      nixpkgsOpensshManPage = "${pkgs.lib.attrsets.getMan pkgs.openssh}/share/man/man1/ssh-keygen.1.gz";
      voidLinuxOpensshPackageContents = pkgs.fetchzip {
        url = "https://mirrors.cicku.me/voidlinux/current/openssh-10.0p2_1.x86_64.xbps";
        hash = "sha256-r9rX7p1wvxkerdFr1lzq79JjYi3NoUzE0YjRra7GQrw=";
        extension = "tar.zst";
        nativeBuildInputs = [ pkgs.zstd ];
        stripRoot = false;
      };
      voidLinuxOpensshManPage = "${voidLinuxOpensshPackageContents}/usr/share/man/man1/ssh-keygen.1";
    in pkgs.mkShellNoCC {
      name = "-shell-for-man-page-comparison";
      package = [
        pkgs.coreutils
        pkgs.man
      ];
      shellHook = ''
        echo Nixpkgs’s ssh-keygen man page:
        man --pager=cat ${pkgs.lib.strings.escapeShellArg nixpkgsOpensshManPage}
        echo Void Linux’s ssh-keygen man page:
        man --pager=cat ${pkgs.lib.strings.escapeShellArg voidLinuxOpensshManPage}
        exit
      '';
    }
    ```
1. Start the script by running this command:

    ```bash
    nix-shell <path to shell.nix>
    ```
1. The script will print both Nixpkgs’s version of `ssh-keygen`’s man page and Void Linux’s version of `ssh-keygen`’s man page (I chose Void Linux because [its one of the few distros that also has a package for version 10.0p2 of OpenSSH](https://repology.org/project/openssh/versions)). Compare the two man pages.

### Expected behaviour

Neither version of the man page contains ` Ns ` in weird places.

### Screenshots

_No response_

### Relevant log output

Here are some relevant lines from Nixpkgs’s version of `ssh-keygen`’s man page:

> ```
>        A number of options are available for moduli generation and screening via the -O flag:
>
>        lines Ns = Ns number
>               Exit after screening the specified number of lines while performing DH candidate screening.
>
>        start-line Ns = Ns line-number
>               Start screening at the specified line number while performing DH candidate screening.
> ```
Here are the same lines as they appear in Void Linux’s version of `ssh-keygen`’s man page:

> ```
>        A number of options are available for moduli generation and screening via the -O flag:
>
>        lines=number
>                Exit after screening the specified number of lines while performing DH candidate screening.
>
>        start-line=line-number
>                Start screening at the specified line number while performing DH candidate screening.
> ```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.05 (Warbler), 25.05.802746.7282cb574e06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/030zwnyrng6gx425qdzmvdi9aqasi27m-nixos-25.05/nixos`

### Notify maintainers

- @philiptaron
- @numinit
- @dasJ
- @Conni2461
- @helsinki-Jo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418140
