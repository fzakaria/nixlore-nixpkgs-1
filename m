From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: use type-checking to enforce buildPlatform & hostPlatform restrictions & restore `hostPlatform == buildPlatform` support
Date: Wed, 05 Feb 2025 17:42:06 +0000
Message-ID: <379411.rc1943395917@nixpkgs.nixlore.dev>
In-Reply-To: <379411.rc1941879390@nixpkgs.nixlore.dev>
References: <379411@nixpkgs.nixlore.dev> <379411.rc1941879390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411#discussion_r1943395917
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -213,13 +243,25 @@ in
> [...]
> +          };
> +        in
> +        # If equivalent to `hostPlatform`, make it actually identical so that `==` can be used
> +        # See https://github.com/NixOS/nixpkgs/issues/278001
> +        if lib.systems.equals elaborated.hostPlatform elaborated.buildPlatform then
> +          cfg.hostPlatform
> +        else
> +          buildPlatform;

For future reference, if anyone ever comes back to this PR.

> > Isn't that essentially what I tried in [eec2100](https://github.com/NixOS/nixpkgs/commit/eec21001b0f7961cb84fe40512e8238ec3effb87) ?
> 
> What was the issue with that approach?

It's not so much that the approach was wrong.. it just wasn't _enough_ - and lead to my later change naturally.

To be able to follow through on my first try, you'd need to make sure that nobody passes elaborated systems into those options - otherwise it doesn't matter whether you apply or not, pass the rawValue on or not. If you don't add an assertion to guard against that, you will end up with **really** hard to debug, obscure errors in entirely different places, though.

Once you add asserts against passing elaborated systems.. you suddenly can't pass `config.nixpkgs.hostPlatform` etc. onwards. But this is not only done in the nixos/nixpkgs module itself - it's done by random consumers, too. So you can't really use an undocumented, internal interface (the one I added with rawValue) to do that. You need access to the original values - and they are there, if we don't `apply`. Which we don't really need to, for any reason.
