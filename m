From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Document stability guarantee
Date: Wed, 26 Jun 2024 21:52:48 +0000
Message-ID: <322733.rc1655565447@nixpkgs.nixlore.dev>
In-Reply-To: <322733.rc1655495890@nixpkgs.nixlore.dev>
References: <322733@nixpkgs.nixlore.dev> <322733.rc1655495890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322733#discussion_r1655565447
X-GitHub-Login: infinisil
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

I think it would be helpful to align on what me mean by "breaking change". On that note I've essentially written a very precise definition of it in [RFC 33](https://github.com/Infinisil/rfcs/blob/deprecation/rfcs/0033-deprecation.md#types-of-deprecation), it's a bit overly formal, but please take a look! In such a framework, I don't consider `lib.mdDoc` to have been a breaking change.

But I also agree that there's a use-case for explicitly experimental features where any breaking change is okay, kind of like [RFC 82 (`lib.experimental`)](https://github.com/NixOS/rfcs/pull/82) and [my experiments with it](https://github.com/tweag/nixpkgs/commit/4df58c50e1f0b0169dfa73461ce4573760b43001). Imo it's all about setting expectations, making sure that users know if they can rely on something or not.

> insisting that lib is infinitely stable while pkgs gets to be broken left, right and center is absurd.

Not sure what you're trying to say with this. I'm not claiming `lib` to be "infinitely" stable (see the exceptions I wrote down), and neither did I saying anything about the stability of `pkgs` here. Personally I _am_ also a strong proponent of ensuring the rest of Nixpkgs to be fairly stable (I even [proposed a bachelor thesis topic](https://infinisil.com/nix-api-tracker.pdf) for this!), but that's not on my priorities right now.
