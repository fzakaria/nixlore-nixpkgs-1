From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix switch inside a path symlinked to nix store
Date: Mon, 16 Jun 2025 10:38:08 +0000
Message-ID: <417191.c2976040110@nixpkgs.nixlore.dev>
In-Reply-To: <417191@nixpkgs.nixlore.dev>
References: <417191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417191#issuecomment-2976040110
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Running the commands in a temp dir or `/` seems prone to error due to needing to convert relative flake urls to absolute in every case where a flake url can somehow be related to the pwd. I doubt you'd get all the cases correct.

I don't think it is that difficult to be honest. From what I understand it is just the `nix build` command that needs to be run inside a temporary directory, and this can be done easily in `subprocess.run` by setting `cwd` parameter.

I gave it a try here: https://github.com/NixOS/nixpkgs/pull/417203.

> Validating that the path looks roughly like a nixos generation seems like a decent thing to do anyway, even if only to deal with cases where people exposed strange things under nixosConfigurations in their flake while flailing around trying to understand flakes or just poking things to see what happens. More effort than a simple reversion, though.

I want to avoid depending more in the NixOS implementation details to be honest.

> Yet another alternative would be to fix the systemd-boot menu builder (and any others affected) to fail gracefully when given weird generations. Also more effort than a reversion... and also probably a good idea regardless.

This probably still needs to be done either way.
