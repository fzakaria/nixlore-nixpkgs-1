From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ride: add darwin support
Date: Tue, 21 May 2024 14:48:25 +0000
Message-ID: <313397.rc1608469107@nixpkgs.nixlore.dev>
In-Reply-To: <313397.rc1608415656@nixpkgs.nixlore.dev>
References: <313397@nixpkgs.nixlore.dev> <313397.rc1608415656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313397#discussion_r1608469107
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ride/package.nix b/pkgs/by-name/ri/ride/package.nix
> @@ -79,11 +88,13 @@ buildNpmPackage rec {
> [...]
> -  ];
> +  nativeBuildInputs =
> +    [
> +      zip
> +      makeWrapper
> +    ]
> +    ++ lib.optionals (!stdenv.isDarwin) [ copyDesktopItems ]
> +    ++ lib.optionals stdenv.isDarwin [ darwin.cctools ];

The formatting is done by `nixfmt-rfc-style`, so I won't change that.

I think I'll stay consistent with using `stdenv.isDarwin` everywhere.
