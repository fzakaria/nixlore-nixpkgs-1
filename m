From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openimageio: 2.5.16.0 -> 3.0.5.0
Date: Wed, 23 Apr 2025 13:40:42 +0000
Message-ID: <401089.rc2056088084@nixpkgs.nixlore.dev>
In-Reply-To: <401089.rc2055882114@nixpkgs.nixlore.dev>
References: <401089@nixpkgs.nixlore.dev> <401089.rc2055882114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401089#discussion_r2056088084
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openimageio/package.nix b/pkgs/by-name/op/openimageio/package.nix
> @@ -15,21 +15,21 @@
> [...]
> +    hash = "sha256-CG2tb6jf7xmQnrLaTqEFKG3g4nkEwZoI44bXxdCRmrM=";
>    };
> 
>    # Workaround broken zlib version detection in CMake < 3.37.
>    postPatch = ''
>      substituteInPlace ./src/cmake/Config.cmake.in \
> -      --replace " @ZLIB_VERSION@" ""
> +      --replace-warn " @ZLIB_VERSION@" ""

Apologies for the incomplete check. It turns out this patch is no longer needed, so I’ve removed it.
