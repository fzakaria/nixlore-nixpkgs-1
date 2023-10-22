From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sun, 22 Oct 2023 22:52:43 +0000
Message-ID: <262594.rc1367984191@nixpkgs.nixlore.dev>
In-Reply-To: <262594.rc1367928920@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.rc1367928920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367984191
X-GitHub-Login: risicle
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

I wouldn't be too afraid to add specific file-level arguments for each, if you already have a use-case where you'll want to omit those flags.

In the worst case scenario without the dedicated arguments you can always `.overrideAttrs (prevAttrs: { configureFlags = lib.remove "--enable-writedup" prevAttrs.configureFlags; })` (a little ugly though)
