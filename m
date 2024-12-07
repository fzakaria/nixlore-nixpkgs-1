From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gsl, with gcc.arch and gcc.tune set to icelake-client
Date: Sat, 07 Dec 2024 10:35:52 +0000
Message-ID: <362759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362759
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build  gsl as per https://nixos.wiki/wiki/Build_flags, either via the single package or system-wide method. For the build log provided, I used:
```
let
  pkgs = import <nixpkgs> {
    localSystem = {
      gcc.arch = "icelake-client";
      gcc.tune = "icelake-client";
      system = "x86_64-linux";
    };
  };
in
  pkgs.gsl
```
## Build log

[gsl Build Log.txt](https://github.com/user-attachments/files/18047993/gsl.Build.Log.txt)

## Additional Context

It worked when building for Skylake using the same method. I did not test any other architectures.

Below is the derivation of the failed icelake-client targeted build:

nix show-derivation
```
$ sudo nix --extra-experimental-features nix-command show-derivation /nix/store/7pwl6z92pxrz4hdhzds3j08pfcdzz45j-gsl-2.8.drv
warning: 'show-derivation' is a deprecated alias for 'derivation show'
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/7pwl6z92pxrz4hdhzds3j08pfcdzz45j-gsl-2.8.drv^*'
{
  "/nix/store/7pwl6z92pxrz4hdhzds3j08pfcdzz45j-gsl-2.8.drv": {
    "args": [
      "-e",
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "builder": "/nix/store/r16pgabb25hamz7vjg3db6d7xkjj0yvf-bash-5.2p37/bin/bash",
    "env": {
      "NIX_CFLAGS_COMPILE": "-mno-fma",
      "__structuredAttrs": "",
      "buildInputs": "",
      "builder": "/nix/store/r16pgabb25hamz7vjg3db6d7xkjj0yvf-bash-5.2p37/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "dev": "/nix/store/7l5y50z52j2j3hzacjjqij1d27wygr6j-gsl-2.8-dev",
      "doCheck": "1",
      "doInstallCheck": "",
      "mesonFlags": "",
      "name": "gsl-2.8",
      "nativeBuildInputs": "",
      "out": "/nix/store/b2lvz08qrm141gg2qa3m5s29r32qf9z5-gsl-2.8",
      "outputs": "out dev",
      "patches": "/nix/store/dlg632b2ja2y9dbgw0ykypp774k298qz-patch-fix-linking.diff",
      "pname": "gsl",
      "postInstall": "moveToOutput bin/gsl-config \"$dev\"\n",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "requiredSystemFeatures": "gccarch-icelake-client",
      "src": "/nix/store/11yrzzax20i7bmbiz9p7vgfz5i9lhc74-gsl-2.8.tar.gz",
      "stdenv": "/nix/store/5p5fkg9qg6mfxwy2wz3sckgvx8vzbypn-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux",
      "version": "2.8"
    },
    "inputDrvs": {
      "/nix/store/45d50j9l9fjpjb4dxmqmm666gpw277bn-patch-fix-linking.diff.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/5n696nqi12wf48m609nwwba7pp10qg85-gsl-2.8.tar.gz.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/cw1jqn4abx8gnb6z8v2lfhjha4drssvw-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/mj51ab418cipwqd1dx41ljm2x0dzcj4j-bash-5.2p37.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "name": "gsl-2.8",
    "outputs": {
      "dev": {
        "path": "/nix/store/7l5y50z52j2j3hzacjjqij1d27wygr6j-gsl-2.8-dev"
      },
      "out": {
        "path": "/nix/store/b2lvz08qrm141gg2qa3m5s29r32qf9z5-gsl-2.8"
      }
    },
    "system": "x86_64-linux"
  }
}

```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.4, NixOS, 25.05 (Warbler), 25.05beta713897.970e93b9f82e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@Artturin @wegank @amesgen

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362759
