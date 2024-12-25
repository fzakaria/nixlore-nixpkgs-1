From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marmite: init at 0.2.3
Date: Wed, 25 Dec 2024 03:29:25 +0000
Message-ID: <367961.rc1897074287@nixpkgs.nixlore.dev>
In-Reply-To: <367961.patch.dff0210660e4@nixpkgs.nixlore.dev>
References: <367961@nixpkgs.nixlore.dev> <367961.patch.dff0210660e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367961#discussion_r1897074287
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marmite/package.nix b/pkgs/by-name/ma/marmite/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs =
> +    [
> +      oniguruma
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.CoreFoundation
> +      darwin.apple_sdk.frameworks.CoreServices
> +    ];

This shouldn't be necessary nowadays with the new apple-sdk pattern
```suggestion
    ;
```
