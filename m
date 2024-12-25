From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Wed, 25 Dec 2024 17:21:58 +0000
Message-ID: <367998.rc1897431735@nixpkgs.nixlore.dev>
In-Reply-To: <367998@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#discussion_r1897431735
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -144090,275 +144090,89 @@ self: {
> [...]
> -         ghc-typelits-natnormalise hashable hasktorch JuicyPixels microlens
> -         mtl mwc-random primitive safe-exceptions singletons transformers
> -         vector
> -       ];
> -       description = "Neural architectures in hasktorch";
> +       configureFlags = [
> +         "--extra-include-dirs=${lib.getDev pkgs.libtorch-bin}/include/torch/csrc/api/include"
> +       ]  ++ lib.optionals pkgs.config.cudaSupport [ "-f cuda" ];

The `"-f cuda"` here relies on `__structuredAttrs = false`, I think you need to split this into two strings
