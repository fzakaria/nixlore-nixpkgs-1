From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sun, 22 Oct 2023 20:35:03 +0000
Message-ID: <262594.rc1367965843@nixpkgs.nixlore.dev>
In-Reply-To: <262594.rc1367928920@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.rc1367928920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367965843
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

In my opinion, yes - it moves quirkiness and complexity out of the main package and it doesn't _really_ do anything that can't be done with `.overrideAttrs`
