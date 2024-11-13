From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] pkgs/by-name/[abc].+ Migrate to new Darwin SDK
Date: Wed, 13 Nov 2024 17:58:10 +0000
Message-ID: <355564.rc1840934303@nixpkgs.nixlore.dev>
In-Reply-To: <355564.rc1839770225@nixpkgs.nixlore.dev>
References: <355564@nixpkgs.nixlore.dev> <355564.rc1839770225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355564#discussion_r1840934303
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -78,43 +68,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      pcre
> +      wxGTK
> +      zlib
> +    ]
> +    ++ lib.optionals alsaSupport [ alsa-lib ]
> +    ++ lib.optionals openalSupport [
> +      (if stdenv.hostPlatform.isDarwin then darwin.apple_sdk.frameworks.OpenAL else openal)
> +    ]

I like the idea of dropping this in its own PR for clarity. That way we can document the change properly.
