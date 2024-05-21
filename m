From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ride: add darwin support
Date: Tue, 21 May 2024 14:16:03 +0000
Message-ID: <313397.rc1608415656@nixpkgs.nixlore.dev>
In-Reply-To: <313397.patch.9be52e31b7d3@nixpkgs.nixlore.dev>
References: <313397@nixpkgs.nixlore.dev> <313397.patch.9be52e31b7d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313397#discussion_r1608415656
X-GitHub-Login: SuperSandro2000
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

```suggestion
  nativeBuildInputs = [
    zip
    makeWrapper
  ] ++ lib.optionals stdenv.isLinux [ copyDesktopItems ]
    ++ lib.optionals stdenv.isDarwin [ darwin.cctools ];
```
