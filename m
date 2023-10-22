From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sun, 22 Oct 2023 16:49:55 +0000
Message-ID: <262594.rc1367936053@nixpkgs.nixlore.dev>
In-Reply-To: <262594.rc1367928920@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.rc1367928920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367936053
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -6,73 +6,119 @@
> [...]
> +    , variant
> +    , defaultFlags ? true
> +    , enableOddCrypto ? false
> +    , extraOptions ? [ ]
> +    , extraFlags ? [ ]
> +    , enableLto ? true
> +    , extraCFLAGS ? ""
> +    , extraLDFLAGS ? ""

Ah, I think I'm starting to grok what you're suggesting!
It helped a lot to see your PR #259070.
Thank you!

Removing `enableOddCrypto` completely is actually fine now that I reverted back to `--enable-sp-math-all`, unlike with `--enable-sp-math`.

I'll add a `variant`.

As HAProxy would need to both `.override` and `.overrideAttrs`, would calling them both be preferred to adding an `extraFlags ? []` or `extraOptions ? []`?
