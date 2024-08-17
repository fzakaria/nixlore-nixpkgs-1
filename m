From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _86Box: darwin support, add maintainer, derivation cleanup (`with lib;` and RFC format)
Date: Sat, 17 Aug 2024 17:56:06 +0000
Message-ID: <335384.c2294927503@nixpkgs.nixlore.dev>
In-Reply-To: <335384@nixpkgs.nixlore.dev>
References: <335384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335384#issuecomment-2294927503
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready for review again @jchv @DontEatOreo @reckenrode  🙏🏻 

Re this:

> @jchv @DontEatOreo reverting this back to draft - just realised it has a weird behaviour on Darwin, the configuration file is not set correctly.
> 
> It should default to `$PWD/86Box.cfg`, but it only works like that on Linux. On Darwin, it defaults to `$out/bin/86Box.cfg` for some reason (wrapper, perhaps?)
> 
> Also, overriding the configuration with `-C` doesn't seem to have effect at all on Darwin 🤔

This only affects Darwin (tested on `aarch64`)  when using relative paths - the output `bin` folder is prepended to the config name

- `86Box` -> cfg file is `/nix/store/hwqbm4yv0mg8mdzzhysdggap9qhb3dmf-86Box-4.1.1/bin/86box.cfg`
- `86Box ./some.cfg` -> cfg file is `/nix/store/hwqbm4yv0mg8mdzzhysdggap9qhb3dmf-86Box-4.1.1/bin/./some.cfg`
- `86Box "$PWD/some.cfg"` -> cfg file is correct 

The behaviour on Linux is this:

- `86Box` -> cfg file is `./86box.cfg`
- `86Box ./some.cfg` -> cfg file is `./some.cfg`
- `86Box "$PWD/some.cfg"` -> same as Darwin

Hard to tell if it's a bug from upstream or us at this stage - going to have a look after this PR.
