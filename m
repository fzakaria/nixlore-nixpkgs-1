From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.5.0 -> 0.7.0
Date: Thu, 29 Jan 2026 04:36:49 +0000
Message-ID: <415771.rc2739913949@nixpkgs.nixlore.dev>
In-Reply-To: <415771.patch.e90ce0a240de@nixpkgs.nixlore.dev>
References: <415771@nixpkgs.nixlore.dev> <415771.patch.e90ce0a240de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415771#discussion_r2739913949
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -74,20 +74,29 @@ let
> [...]
>    ];
>  
> -  cargoHash = "sha256-YGGtS8gJJQKIgXxMWjO05ikSVdfVNs+cORbJ+Wf88y4=";
> +  postPatch =
> +    # LTO significantly increases the build time (12m -> 1h)
> +    ''
> +      substituteInPlace Cargo.toml \
> +        --replace-fail \

maby "lto = thin" is not too slow ?
