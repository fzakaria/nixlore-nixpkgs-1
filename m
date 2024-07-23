From: "saippua" <saippua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tensorflow and grpcio
Date: Tue, 23 Jul 2024 10:46:56 +0000
Message-ID: <329378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329378
X-GitHub-Login: saippua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Here is a flake for reproduction:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
  };
  outputs = { self, nixpkgs, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
      };
    in
    {
      devShell.${system} = pkgs.mkShell {
        buildInputs = with pkgs; [
          (python311.withPackages (ps: with ps; [
            tensorflow

            # Only one of these is required to get the error
            grpcio
            # torch
          ]))
        ];
      };
    };
}
```
`nix develop` to run.
### Build log

```console
error: collision between `/nix/store/rwmznwz8gc40mhjmf30x795v1xr5wqgm-python3.11-grpcio-1.62.2/lib/python3.11/site-packages/grpcio-1.62.2.dist-info/RECORD' and `/nix/store/rwlqlw34il4vdjcdvmxi28krm3hmxvwb-python3.11-grpcio-1.62.2/lib/python3.11/site-packages/grpcio-1.62.2.dist-info/RECORD'
```

I also tried running the flake on `nixpkgs-unstable`. This also fails, but the error is slightly different:
```console
sourcing setup hook '/nix/store/3khc1xyr6gjxay09cs5zvbz1is1dn45d-make-binary-wrapper-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/jlcm4q3p5gzc9nfc8fxd8mkhcrv9zcrq-die-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh'
sourcing setup hook '/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh'
sourcing setup hook '/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh'
sourcing setup hook '/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh'
sourcing setup hook '/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh'
sourcing setup hook '/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh'
sourcing setup hook '/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh'
sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
sourcing setup hook '/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh'
sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
error: collision between `/nix/store/gykqkh9n41y2qhc1a1nq072mvvvjljkm-python3.11-grpcio-1.64.1/lib/python3.11/site-packages/grpc/_cython/__pycache__/__init__.cpython-311.pyc' and `/nix/store/025y3kazq799ckbaaka939ig7mik5qrp-python3.11-grpcio-1.64.1/lib/python3.11/site-packages/grpc/_cython/__pycache__/__init__.cpython-311.pyc'
```

### Additional context

I'm trying to create a shell with `tensorflow` and `pytorch`, however, I get the collision error. The same error happens in a shell with just `tensorflow` and `grpcio`, so I'm assuming that means that Tensorflow is using some modified version of `grpcio` which collides with the `nixpkgs` version.

I tried to debug this myself, but after looking at the `tensorflow` derivation, I couldn't find anything which looked like it could be overriding the `grpcio`...

However, I can have a shell with `torch` and `grpcio` and it works just fine, so I'm assuming this is a Tensorflow issue?

### Notify maintainers

@abbradar @ndl @mweinelt 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.20240220.526d051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329378
