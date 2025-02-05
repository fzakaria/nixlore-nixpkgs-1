From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-calculator: init at 0.1.1
Date: Wed, 05 Feb 2025 09:03:03 +0000
Message-ID: <379412.rc1942483244@nixpkgs.nixlore.dev>
In-Reply-To: <379412.patch.3451497d0e56@nixpkgs.nixlore.dev>
References: <379412@nixpkgs.nixlore.dev> <379412.patch.3451497d0e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379412#discussion_r1942483244
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-calculator/package.nix b/pkgs/by-name/co/cosmic-ext-calculator/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    (placeholder "out")
> +    "--set"
> +    "bin-src"
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/${meta.mainProgram}"
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/${meta.mainProgram} \

```suggestion
    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-ext-calculator"
  ];

  postInstall = ''
    wrapProgram $out/bin/cosmic-ext-calculator \
```
I think that using `meta.mainProgram` in the derivation is discouraged.
