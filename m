From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv.mkDerivation: patches with renames fail to apply
Date: Thu, 02 Jan 2025 20:27:54 +0000
Message-ID: <370363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370363
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`stdenv.mkDerivation` patches fail to apply with the following case

## Steps To Reproduce

Steps to reproduce the behavior:
```nix
{
  nixpkgs ? fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz",
  pkgs ? import nixpkgs { },
}:
pkgs.stdenv.mkDerivation {
  preferLocalBuild = true;
  allowSubstitutes = false;
  phases = "unpackPhase patchPhase installPhase";
  installPhase = "cp -R ./ $out";
  src = nixpkgs;
  name = "nixpkgs-patched";
  patches =
    builtins.map pkgs.fetchpatch2 [
      {
        url = "https://github.com/NixOS/nixpkgs/pull/369415.diff?full_index=1";
        hash = "sha256-KN1megdQEm1R1L+0GfZF1hj+8UMm0gsnEtplDGIMvHY=";
      }
      {
        url = "https://github.com/NixOS/nixpkgs/pull/370188.diff?full_index=1";
        hash = "sha256-++5G/uuadsdTelaB/D5oVmN4J4dr/7CVOG6YF0L3Wac=";
      }
    ]
    # can't use fetchpatch2 with patches which have file renames, see nixpkgs#32084 nixpkgs#266556
    ++ builtins.map pkgs.fetchurl [
      {
        url = "https://github.com/kachick/nixpkgs/pull/3.diff?full_index=1";
        hash = "sha256-CGvpk5ZEI3FVe/uH+0I5PkNTg97eqxDp9Y9HuCE7MjE=";
      }
    ];
}
```
See error:
```console
$ ls $(nix-build applypatches.nix --no-out-link)/pkgs/by-name/dp/dprint/plugins/
this derivation will be built:
  /nix/store/i220wjlyf3pqg9cb9frmv0vxxw1y9smk-nixpkgs-patched.drv
building '/nix/store/i220wjlyf3pqg9cb9frmv0vxxw1y9smk-nixpkgs-patched.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/il9cqlynm0bh10i1hg1hcl0xz48v0lkf-8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source
source root is 8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source
Running phase: patchPhase
applying patch /nix/store/yqmrjc13zf449xv31c6b9ar0z9vwdm1w-369415.diff?full_index=1
patching file pkgs/top-level/all-packages.nix
Hunk #1 succeeded at 5963 (offset 44 lines).
patching file pkgs/by-name/dp/dprint/plugins/default.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
patching file pkgs/by-name/dp/dprint/plugins/update-plugins.py
applying patch /nix/store/a8nfhzrqs3ly4zjqrf9ibp2g4fsi03x6-370188.diff?full_index=1
patching file pkgs/by-name/dp/dprint/plugins/default.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
patching file pkgs/by-name/dp/dprint/plugins/example.css
patching file pkgs/by-name/dp/dprint/plugins/example.graphql
patching file pkgs/by-name/dp/dprint/plugins/example.html
patching file pkgs/by-name/dp/dprint/plugins/example.ipynb
patching file pkgs/by-name/dp/dprint/plugins/example.yaml
applying patch /nix/store/0b8j4p002ixixhs9rlvq2sd4y3yrygv9-3.diff?full_index=1
patching file pkgs/by-name/dp/dprint/plugins/default.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
patching file pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix
patching file pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
patching file pkgs/by-name/dp/dprint/plugins/testdata/example.css (renamed from pkgs/by-name/dp/dprint/plugins/example.css)
Cannot rename file without two valid file names
patching file pkgs/by-name/dp/dprint/plugins/testdata/example.graphql (renamed from pkgs/by-name/dp/dprint/plugins/example.graphql)
patching file pkgs/by-name/dp/dprint/plugins/testdata/example.html (renamed from pkgs/by-name/dp/dprint/plugins/example.html)
patching file pkgs/by-name/dp/dprint/plugins/testdata/example.ipynb (renamed from pkgs/by-name/dp/dprint/plugins/example.ipynb)
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
Cannot rename file without two valid file names
patching file pkgs/by-name/dp/dprint/plugins/testdata/example.yaml (renamed from pkgs/by-name/dp/dprint/plugins/example.yaml)
patching file pkgs/by-name/dp/dprint/plugins/update-plugins.py
error: builder for '/nix/store/i220wjlyf3pqg9cb9frmv0vxxw1y9smk-nixpkgs-patched.drv' failed with exit code 1;
```
I am trying fetchurl above because fetchpatch2 doesn't work for renames, it is a known issue. #32084

## Additional context

the below does run successfully
```shell
# nixpkgs local checkout, git fetch once to get latest master
git checkout aa1627035626b9a47989b83c70d13859ea2d88da
curl -L https://github.com/NixOS/nixpkgs/pull/369415.diff | git apply -
curl -L https://github.com/NixOS/nixpkgs/pull/370188.diff | git apply -
curl -L https://github.com/kachick/nixpkgs/pull/3.diff | git apply -
nix build -f default.nix dprint-plugins --print-out-paths --no-link
```
Initially I was using `applyPatches`, which is just a mkDerivation call.

## Expected behavior

Expect patches with renames to be handled properly in stdenv.mkDerivation.

## Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```
## Notify maintainers

@NixOS/stdenv

Apologies in advance if it is a known issue, In my search I couldn't find one

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370363
