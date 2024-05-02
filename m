From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jikken: init at 0.7.1
Date: Thu, 02 May 2024 17:17:53 +0000
Message-ID: <305885.rc1588007512@nixpkgs.nixlore.dev>
In-Reply-To: <305885.patch.f83c48b2c768@nixpkgs.nixlore.dev>
References: <305885@nixpkgs.nixlore.dev> <305885.patch.f83c48b2c768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305885#discussion_r1588007512
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jikken/package.nix b/pkgs/by-name/ji/jikken/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      openssl
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.IOKit
> +      darwin.apple_sdk.frameworks.Security
> +    ];
> +
> +  passthru.updateScript = nix-update-script {};

I believe the RFC166-style formatting would be
```suggestion
  passthru.updateScript = nix-update-script { };
```
I'll just (re-)run `nixfmt-rfc-style` on your PR and merge though
