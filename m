From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 18:58:53 +0000
Message-ID: <350817.rc1815566418@nixpkgs.nixlore.dev>
In-Reply-To: <350817.patch.7fe6b3351aff@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.patch.7fe6b3351aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1815566418
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -17,12 +21,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ];
> +  nativeBuildInputs =
> +    [
> +      pkg-config
> +    ]
> +    ++ (lib.optionals stdenv.hostPlatform.isWindows [
> +      autoreconfHook # The Windows patch modifies autotools files
> +      (curl.override { pslSupport = false; }).dev # Provides curl-config

Since you're an upstream dev I'll say that you shouldn't use `-config` files, instead use pkg-config when possible, you're checking for `--protocols` which are available in the pc file as `supported_protocols`

Also you should be substituting the path to `curl-config` where it's required when it's not complicated.
