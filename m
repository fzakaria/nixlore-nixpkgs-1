From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 18:38:41 +0000
Message-ID: <350817.rc1815544243@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1814557900@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1814557900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1815544243
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -17,12 +24,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    curl
> -  ];
> +  nativeBuildInputs =
> +    [
> +      pkg-config
> +    ]
> +    ++ (lib.optionals isWindows [
> +      cmake

Correct. Autotools is the first class citizen. Supporting Cmake is a "best effort only". And now that the autotools supports cross compiling, there isn't any reason we would need to pursue converting this derivation to Cmake. The only extra feature it offers at the moment is Python and Perl bindings through Swig, which we are not building.
