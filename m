From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow specifying specialArgs from nixos-rebuild?
Date: Mon, 01 Jul 2024 05:16:53 +0000
Message-ID: <323717.c2199255372@nixpkgs.nixlore.dev>
In-Reply-To: <323717@nixpkgs.nixlore.dev>
References: <323717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323717#issuecomment-2199255372
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, there is no way to specify them when using `nixos-rebuild` with a non-Flake-based configuration.

You can generally use `_module.args`, unless you need to use them in `imports`. Though, even `_module.args` can often be mis-/over-used when people are just afraid of learning how to use options properly.

> * Perhaps improving NixOS module options is possible, e.g. by using fixpoint evaluation to avoid the infinite recursion problem?

What do you believe `lib.evalModules` does in the first place?

> I think a `--special-arg NAME VALUE` switch for `nixos-rebuild` would be a nice addition for these circumstances, and to make it possible to parametrize NixOS configurations in general.

This would be a bad idea for reproducibility.

> * It's possible to return modules from functions. However, this 1. [seems to be a legacy format which causes problems such as with error locations](https://stackoverflow.com/questions/47650857/nixos-module-imports-with-arguments#comment82676694_47654799),

You can set `_file` to work around this.

> and 2. requires passing the arguments from the top-level downwards for each import, unlike module options and `specialArgs` which are available globally.

... and `_module.args`.

> * An unversioned file containing any local data that would otherwise be passed as parameters, however, this prohibits building multiple configurations in one go.
> * `builtins.getEnv` would be roughly equivalent to an unversioned file, with additional caveats.

These would be even worse ideas, as they throw reproducibility out the window.
