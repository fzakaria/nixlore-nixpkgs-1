From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Fri, 22 Nov 2024 09:07:16 +0000
Message-ID: <356622.c2493256568@nixpkgs.nixlore.dev>
In-Reply-To: <356622@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#issuecomment-2493256568
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> [:/data/git/nixpkgs] update-pyfa-2.61.0 ± nix-shell -p nixfmt-rfc-style --run "nixfmt --check 'pkgs/by-name/py/pyfa/package.nix'"
> [:/data/git/nixpkgs] update-pyfa-2.61.0 ± nix-shell -p nixfmt-classic --run "nixfmt --check 'pkgs/by-name/py/pyfa/package.nix'"
> pkgs/by-name/py/pyfa/package.nix: not formatted
> ```
> 
> 😕

You can format it with `nixfmt-rfc-style` (omit the `--check`) and commit the changes: `nix-shell -p nixfmt-rfc-style --run "nixfmt 'pkgs/by-name/py/pyfa/package.nix'"`.

Edit: if it still doesn't work, maybe your `nixfmt-rfc-style` is outdated, you can run a pretty recent version with `nix run github:NixOS/nixpkgs/nixos-unstable#nixfmt-rfc-style --extra-experimental-features nix-command --extra-experimental-features flakes -- 'pkgs/by-name/py/pyfa/package.nix'`.

Nit: can you configure your editor to use 2 space indentation in nixpkgs? There are tabs in `configurePhase` and likely that's why you didn't spot the formatting issue.
