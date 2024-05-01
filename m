From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.guix does not exist
Date: Wed, 01 May 2024 18:11:30 +0000
Message-ID: <308327.c2088865602@nixpkgs.nixlore.dev>
In-Reply-To: <308327@nixpkgs.nixlore.dev>
References: <308327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308327#issuecomment-2088865602
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the line above should be `cfg = with lib; ...`

No, that's not how nix or nixos modules work; options are defined under `options`, and values are set or accessed via `config`. Also, `cfg` on the LHS of the `=` means "the literal name `cfg`", not the binding defined in the let expression earlier.

Some more background on how to write modules: https://nixos.org/manual/nixos/stable/#sec-writing-modules
As well as nix language syntax: https://nixos.org/manual/nix/stable/language/values#attribute-set

If you're facing an error, please provide the _full_ error, as well as the full context of the config.
The output of `nix-shell -p nix-info --run "nix-info -m"` would be helpful as well.
