From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Tue, 18 Jun 2024 08:46:50 +0000
Message-ID: <320502.rc1644085117@nixpkgs.nixlore.dev>
In-Reply-To: <320502.rc1643692447@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev> <320502.rc1643692447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#discussion_r1644085117
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -2,33 +2,36 @@
> [...]
>    };
>    sourceRoot = "SPAdes-${finalAttrs.version}/src";
>  
> -  env.CXXFLAGS = toString [
> -    # GCC 13: error: 'uint32_t' does not name a type
> -    "-include cstdint"
> -  ];
> +  patches = [ ./copytree.patch ];

I made this patch and submitted it upstream... https://github.com/ablab/spades/pull/1314
