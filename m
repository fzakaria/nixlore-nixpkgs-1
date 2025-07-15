From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make update script shebangs independent of the current working directory
Date: Tue, 15 Jul 2025 19:52:15 +0000
Message-ID: <425551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425551
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update scripts with shebangs currently come in two main flavours, none of which are both pure and can be run from anywhere:

1. `-p <list of packages>`: Nixpkgs unspecified, meaning it comes from whatever `NIX_PATH` the user has configured which is impure
2. `-p <list of packages> -I nixpkgs=.`: Nixpkgs specified to be the current repository, but it requires running the script from the repo root

Nix version 2.24 notably improved handling of shebang arguments to be relative, but `-I` seems to have been left out, even though it was mentioned: https://github.com/NixOS/nix/pull/5088#issuecomment-981595146

What works however is this (with an appropriate number of `../`'s):

`-E 'with import ../../../.. {}; mkShell { packages = [ <list of packages> ]; }'`

This is always using the current Nixpkgs repo, while also supporting running from any directory since Nix 2.24

I propose we switch all update shebangs to this format and recommend in the contributor docs going forward

Ping @jtojnar @roberth @arobertn @matthewbauer @MattSturgeon @wolfgangwalther

## Alternatives

- Fix `-I` not being relative in Nix. Problem: Takes a while to propagate to everybody, it's a breaking change, and I don't want to bother implementing that
- Use a `shell.nix` file next to the update script which specifies all the inputs, then use `#!nix-shell -i <interpreter> .`. Problem: Doesn't work with `passthru.updateScript = ./update.sh`
- Don't let people use update scripts from non-Nixpkgs root by requiring the use of `nix-shell maintainers/scripts/update.nix`
- Set `NIX_PATH` in the development shell

## Related

- This is independent of which version of Nixpkgs should be used, which is also being discussed in https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2205316498
- https://github.com/NixOS/nixpkgs/issues/295028
- https://github.com/NixOS/nixpkgs/blob/7c4f34d1d13a4776aa1c96183ddfd6da2fdd601d/pkgs/README.md?plain=1#L952

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425551
