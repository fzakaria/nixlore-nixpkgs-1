From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.2.1 -> 4.2.2
Date: Sat, 21 Dec 2024 19:43:25 +0000
Message-ID: <366871.r2518937182@nixpkgs.nixlore.dev>
In-Reply-To: <366871@nixpkgs.nixlore.dev>
References: <366871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366871#pullrequestreview-2518937182
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:heavy_check_mark: `src` hash checked manually:
```console
❯ nix-prefetch-github sylabs singularity --rev refs/tags/v4.2.2
{
    "owner": "sylabs",
    "repo": "singularity",
    "rev": "d8c4ba542a0200c62fc2030d8d0d850de5f8a2de",
    "hash": "sha256-BW+oUZh82m2QDf0tUKRLcPk3mUpkukZkVzSIfXtQwio="
}
```
:heavy_check_mark: `vendorHash` checked manually. (overrided via nix command manually as nixpkgs-review is currently broken for packages depending on `ninja`):
```console
nixpkgs_factor-lang on  HEAD (fd52af0) [$] 
✦ ❯ nix build --impure --expr "(import ./. { }).singularity.overrideAttrs { vendorHash = ''''; }"
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
error: hash mismatch in fixed-output derivation '/nix/store/3xxysn0iw3wngdpm8icn109cdy4xwcrr-singularity-ce-4.2.2-go-modules.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-ed779LFPL38i/+pGlGIty9I/SvOtjF4/dOAx8zY7Y5E=
error: 1 dependencies of derivation '/nix/store/m7wizixzfcz0vh41m84h3cqfg37rrmjf-singularity-ce-4.2.2.drv' failed to build
```
:heavy_check_mark: Image runs:
```console
❯ nix run github:NixOS/nixpkgs/refs/pull/366871/merge#singularity -- exec $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/refs/pull/366871/merge#singularity.tests.image-hello-cowsay) hello | LANG=C.UTF-8 nix run github:NixOS/nixpkgs/refs/pull/366871/merge#singularity -- exec $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/refs/pull/366871/merge#singularity.tests.image-hello-cowsay) cowsay
INFO:    Mounting image with FUSE.
INFO:    Mounting image with FUSE.
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
 _______________
< Hello, world! >
 ---------------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
