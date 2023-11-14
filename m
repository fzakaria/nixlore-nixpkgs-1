From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: fix build on x86_64-darwin
Date: Tue, 14 Nov 2023 06:48:43 +0000
Message-ID: <267214.rc1392062814@nixpkgs.nixlore.dev>
In-Reply-To: <267214.patch.209591e7c78e@nixpkgs.nixlore.dev>
References: <267214@nixpkgs.nixlore.dev> <267214.patch.209591e7c78e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267214#discussion_r1392062814
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -60,6 +60,12 @@ stdenv.mkDerivation rec {
>    ]
>    ;
>  
> +  env = lib.optionalAttrs stdenv.isDarwin {
> +    # Ensure that there is enough space for the `fixDarwinDylibNames` hook to
> +    # update the install names of the output dylibs.
> +    NIX_CFLAGS_LINK = "-Wl,-headerpad_max_install_names";

Does this work?

```suggestion
    NIX_LDFLAGS = "-headerpad_max_install_names";
```
