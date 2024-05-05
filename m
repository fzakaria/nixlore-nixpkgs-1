From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Sun, 05 May 2024 08:49:21 +0000
Message-ID: <308377.c2094691098@nixpkgs.nixlore.dev>
In-Reply-To: <308377@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#issuecomment-2094691098
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python tests have always been enabled because it is otherwise very hard to
judge during build time whether the package will work at all.

On Sun, May 5, 2024, 01:44 Toma ***@***.***> wrote:

> @TomaSajt <https://github.com/TomaSajt>
>
> Here's the change that broke/changed the old default of false to true:
> f7e28bf
> <https://github.com/NixOS/nixpkgs/commit/f7e28bf5d8181926e600a222cb70180519d09726>
>
> Thanks a lot for finding it out! (#68244
> <https://github.com/NixOS/nixpkgs/pull/68244>)
>
> We could also set config.doCheckByDefault or true as the default, so that
> it starts respecting the config value again. This should not cause
> rebuilds, unless you have the config set to false, but then you're
> probably always expecting massive rebuilds anyway.
>
> According to the documentation
> <https://nixos.org/manual/nixpkgs/unstable/#opt-doCheckByDefault>,
> config.doCheckByDefault is "default to false", and "changing the default
> may cause a mass rebuild." AFAIK, it is unexpected for doCheckByDefault =
> false to cause rebuild.
>
> Oh, I see. I didn't see that it was set by default.
> I thought the docs would be something like: "either set this to true/false
> to force it to be true/false, or don't set it to leave the choice to the
> builder helpers".
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/308377#issuecomment-2094503192>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ3Y22OESB5N55DNN4CLZAVXFNAVCNFSM6AAAAABHCTZE5CVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDAOJUGUYDGMJZGI>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
