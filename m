From: "Ivorforce" <Ivorforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Wed, 01 Jan 2025 17:26:39 +0000
Message-ID: <369997.c2567086439@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-2567086439
X-GitHub-Login: Ivorforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 1. Add both `pkgs.python39` and `pkgs.python312` to a build environment (`home-manager` for me).
> 
> I mean... don't do that? Use dev shells instead.

I don't think "don't do that" is always applicable as dev setups can get very complicated :)
While I agree that's not a good situation to be in, all we can do in the industry is work around it. Having multiple non-competing python versions in the standard shell is a very normal thing to have when working with python. Using nix to install them, as opposed to other python version managers, would be one less problem to have, even if it's not ideal from nix's perspective.

That being said, shells were able to solve the problem in the specific repository I am working with. For posterity, this is my (luckily very simple) setup:

`shell.nix`
```nix
let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
  pkgs = import nixpkgs { config = {}; overlays = []; };
in

pkgs.mkShellNoCC {
  packages = with pkgs; [
    python39
  ];
}
```

`set up by`
```bash
❯ nix-shell
❯ poetry install
```

_(henceforth usable as per poetry workflow, nix-shell no longer needed)_

### Verdict
I'll keep the issue open to track it, since it may come up again. I propose installing `python` from nix to only link version-specific binaries (e.g. `python3.9`) and none that could cause collisions (like `python3`). This should be pretty sane, and is unlikely to cause problems. If this is not possible by default, perhaps it is possible to have an option that does that?
