From: "eth3lbert" <eth3lbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcov: fix build on Darwin
Date: Fri, 28 Jun 2024 04:47:05 +0000
Message-ID: <323087.rc1658136161@nixpkgs.nixlore.dev>
In-Reply-To: <323087.rc1658135593@nixpkgs.nixlore.dev>
References: <323087@nixpkgs.nixlore.dev> <323087.rc1658135593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323087#discussion_r1658136161
X-GitHub-Login: eth3lbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/lcov/default.nix b/pkgs/development/tools/analysis/lcov/default.nix
> @@ -16,9 +16,8 @@ let
>      perlPackages.DevelCover
>      perlPackages.GD
>      perlPackages.JSONXS
> -    perlPackages.MemoryProcess
>      perlPackages.PathTools
> -  ];
> +  ] ++ lib.optional (!stdenv.isDarwin) [ perlPackages.MemoryProcess ];

Thanks! Good catch!
