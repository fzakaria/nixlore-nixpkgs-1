From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.uamqp: 1.6.9 -> 1.6.11
Date: Mon, 04 Nov 2024 02:44:39 +0000
Message-ID: <353152.rc1827139056@nixpkgs.nixlore.dev>
In-Reply-To: <353152.rc1826929526@nixpkgs.nixlore.dev>
References: <353152@nixpkgs.nixlore.dev> <353152.rc1826929526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353152#discussion_r1827139056
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uamqp/default.nix b/pkgs/development/python-modules/uamqp/default.nix
> @@ -17,41 +17,19 @@
> [...]
> -        hash = "sha256-EqDfG1xAz5CG8MssSSrz8Yrje5qwF8ri1Kdw+UUu5ms=";
> -      })
> -      # Fix incompatible function pointer conversion error with clang 16.
> -      ./clang-fix-incompatible-function-pointer-conversion.patch
> -    ];
> +  patches = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
> +    ./darwin-azure-c-shared-utility-corefoundation.patch
> +  ];

I removed the patch as it didn't seem to be needed anymore. Thanks.
