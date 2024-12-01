From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 01 Dec 2024 15:31:38 +0000
Message-ID: <354543.c2509817373@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2509817373
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lunagl Extra explanations: That's because the attrset is wrapped both explicitly with `recurseIntoAttrs` and automatically by Nixpkgs, which introduces some extra attributes into it:
```nix
nix-repl> nixpkgs = builtins.getFlake "nixpkgs/nixos-unstable"

nix-repl> pkgs = nixpkgs.legacyPackages.x86_64-linux

nix-repl> pkgs.nerd-fonts
{
  # ...
  override = { ... };
  overrideDerivation = «lambda overrideDerivation @ /nix/store/h5v6brw3yj14b52a58imzjm3mid6scsz-source/lib/customisation.nix:151:32»;
  # ...
  recurseForDerivations = true;
  # ...
}
```
~And as an alternative to `builtins.isPath`, filter `builtins.attrValues pkgs.nerd-fonts` with `lib.attrsets.isDerivation` also results in the right attributes.~

Sorry, I did not recognized that derivations are not paths. Just specify
```nix
builtins.filter lib.isDerivation (builtins.attrValues pkgs.nerd-fonts)
```
instead.
