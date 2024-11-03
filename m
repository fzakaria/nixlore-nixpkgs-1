From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.uamqp: 1.6.9 -> 1.6.11
Date: Sun, 03 Nov 2024 09:29:47 +0000
Message-ID: <353152.rc1826929526@nixpkgs.nixlore.dev>
In-Reply-To: <353152.patch.b8b2bef74a59@nixpkgs.nixlore.dev>
References: <353152@nixpkgs.nixlore.dev> <353152.patch.b8b2bef74a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353152#discussion_r1826929526
X-GitHub-Login: tjni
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

I don't have x86_64-darwin so can't test, but I wonder if this is still needed even after the Darwin rework. (It sucks that we have to wait for 9-10 hours for an ofborg eval.)
