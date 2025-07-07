From: "noudjuhhh" <noudjuhhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: fix build by adding openssl.dev to buildInputs
Date: Mon, 07 Jul 2025 17:43:11 +0000
Message-ID: <423191.rc2190711430@nixpkgs.nixlore.dev>
In-Reply-To: <423191.rc2190594562@nixpkgs.nixlore.dev>
References: <423191@nixpkgs.nixlore.dev> <423191.rc2190594562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423191#discussion_r2190711430
X-GitHub-Login: noudjuhhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -27,6 +27,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pkg-config
>      openssl
>    ];
> +  buildInputs = [
> +    openssl.dev
> +  ];

Nice, thanks! It actually turns out that it doesn't need openssl in nativeBuildInputs, so I'll remove it from there as well.
