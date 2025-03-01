From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel.kernels.*: "source/rust/Makefile: No such file or directory" when try to generate rust-analyzer project file
Date: Sat, 01 Mar 2025 18:30:39 +0000
Message-ID: <386164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386164
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When i use shell declarated as below with any `pkgs.linuxKernel.kernels.` package.

```nix
let
  linux = pkgs.linuxKernel.kernels.linux_6_13;
in
pkgs.mkShell {
  packages = [ linux.moduleBuildDependencies pkgs.clang-tools ];

  LINUX_MODULES_FOLDER = "${linux.dev}/lib/modules/${linux.modDirVersion}";
  RUST_LIB_SRC = pkgs.rustPlatform.rustLibSrc;

  shellHook = ''
    echo "Current Linux Kernel used : ${linux.version}"
  '';
};
```

> Copied from my current nix sell configuration so can contains nix error.

I can't run command below because it can't find source/rust/Makefile

```console
make -C $LINUX_MODULES_FOLDER/build M=$(pwd) rust-analyzer
```

Result of `ls -l $LINUX_MODULES_FOLDER/source/rust/`

```console
$ ls -l $LINUX_MODULES_FOLDER/source/rust/
total 8
dr-xr-xr-x 2 root root 4096 janv.  1  1970 bindings
dr-xr-xr-x 2 root root 4096 janv.  1  1970 uapi
```

Tested packages:

- linuxKernel.kernels.linux_6_13
- linuxKernel.kernels.linux_zen

### Steps to reproduce

- Use my shell declaration
- Run `make -C $LINUX_MODULES_FOLDER/build M=$(pwd) rust-analyzer`

### Expected behaviour

Build well

### Screenshots

_No response_

### Relevant log output

```console
$  make -C $LINUX_MODULES_FOLDER/build M=$(pwd) rust-analyzer
make : on entre dans le répertoire « /nix/store/0230qd3sf1v9989c5g8g84br77rrkfc0-linux-6.13.4-dev/lib/modules/6.13.4/build »
make[1] : on entre dans le répertoire « /home/florian/Projets/Perso/kernel_module_learn »
/nix/store/0230qd3sf1v9989c5g8g84br77rrkfc0-linux-6.13.4-dev/lib/modules/6.13.4/source/scripts/Makefile.build:41: /nix/store/0230qd3sf1v9989c5g8g84br77rrkfc0-linux-6.13.4-dev/lib/modules/6.13.4/source/rust/Makefile: No such file or directory
make[3]: *** Aucune règle pour fabriquer la cible « /nix/store/0230qd3sf1v9989c5g8g84br77rrkfc0-linux-6.13.4-dev/lib/modules/6.13.4/source/rust/Makefile ». Arrêt.
make[2]: *** [/nix/store/0230qd3sf1v9989c5g8g84br77rrkfc0-linux-6.13.4-dev/lib/modules/6.13.4/source/Makefile:2026: rust-analyzer] Error 2
make[1]: *** [/nix/store/0230qd3sf1v9989c5g8g84br77rrkfc0-linux-6.13.4-dev/lib/modules/6.13.4/source/Makefile:251: __sub-make] Error 2
make[1] : on quitte le répertoire « /home/florian/Projets/Perso/kernel_module_learn »
make: *** [/nix/store/0230qd3sf1v9989c5g8g84br77rrkfc0-linux-6.13.4-dev/lib/modules/6.13.4/source/Makefile:251: __sub-make] Error 2
make : on quitte le répertoire « /nix/store/0230qd3sf1v9989c5g8g84br77rrkfc0-linux-6.13.4-dev/lib/modules/6.13.4/build »
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.3-zen1, NixOS, 25.05 (Warbler), 25.05.20250224.0196c01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source`

### Notify maintainers

@TredwellGit 
@K900 
@Ma27 
@NeQuissimus 
@alyssais 
@thoughtpolice 
@thiagokokada 
@JerrySM64 
@AxerTheAxe 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/386164
