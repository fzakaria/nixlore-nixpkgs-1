From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Document stability guarantee
Date: Sun, 07 Jul 2024 13:49:14 +0000
Message-ID: <322733.rc1667698795@nixpkgs.nixlore.dev>
In-Reply-To: <322733.rc1655495890@nixpkgs.nixlore.dev>
References: <322733@nixpkgs.nixlore.dev> <322733.rc1655495890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322733#discussion_r1667698795
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -57,6 +57,11 @@ Don't have multiple changes in one PR, instead split it up into multiple ones.
>  
>  This keeps the conversation focused and has a higher chance of getting merged.
>  
> +### Ensure backwards compatibility
> +
> +`lib` is the effective standard library for Nix, both for Nixpkgs and third-parties.
> +Because of that it's important to make sure that the interface isn't changed in a breaking way.

> 👀 I think you're referring to the NixOS library nixos/lib, and I'd be guilty of that. We could rename that function there if you think it's confusing. To be clear that library is supposed to be NixOS-as-a-library, and not a clone of Nixpkgs lib.

Yes I'm and yes I think having different names would make sense here, e.g. lib.evalModules and lib.evalNixOS or something similar. E.g. I was talking with someone about the `minimalModules` feature flag some time ago, and differentiating between `lib/` and `nixos/lib` was a bit confusing here.

> As for the flake lib, that's definitely a problem. I'd be in favor of moving the Nixpkgs lib to (getFlake "nixpkgs").lib.lib, so that lib.nixos isn't presented as a Nixpkgs lib sublibrary.

> What's the other entrypoint?

IIRC there is the flake one, the `lib/` one, the lib that gets passed to you inside a nixos module and `pkgs.lib`

> infinisil has done a great job at maintaining lib, and he always listens to contributors, so I really don't get why the tone changed.

I want to disagree with this, I know at least one case where people opted to contribute to nixos/lib/ instead of lib/ and multiple cases where people out right started to avoid contributing to nixpkgs because of the dreadful experiences they had trying to contribute to lib/
