From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Sat, 04 May 2024 23:44:00 +0000
Message-ID: <308377.c2094503192@nixpkgs.nixlore.dev>
In-Reply-To: <308377@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#issuecomment-2094503192
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @TomaSajt
> 
> > Here's the change that broke/changed the old default of `false` to `true`: [f7e28bf](https://github.com/NixOS/nixpkgs/commit/f7e28bf5d8181926e600a222cb70180519d09726)
> 
> Thanks a lot for finding it out! (#68244)
> 
> > We could also set `config.doCheckByDefault or true` as the default, so that it starts respecting the config value again. This should not cause rebuilds, unless you have the config set to `false`, but then you're probably always expecting massive rebuilds anyway.
> 
> According to [the documentation](https://nixos.org/manual/nixpkgs/unstable/#opt-doCheckByDefault), `config.doCheckByDefault` is "default to `false`", and "changing the default may cause a mass rebuild." AFAIK, it is unexpected for `doCheckByDefault = false` to cause rebuild.

Oh, I see. I didn't see that it was set by default.
I thought the docs would be something like: "either set this to true/false to force it to be true/false, or don't set it to leave the choice to the builder helpers".

I expected it to be this way, because every place that mentions this config option has an `or false` after it.
