From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.defaultCrateOverrides: adding native support for PyO3 and mlua-sys
Date: Wed, 12 Feb 2025 09:47:55 +0000
Message-ID: <381161.rc1952314601@nixpkgs.nixlore.dev>
In-Reply-To: <381161.rc1950904622@nixpkgs.nixlore.dev>
References: <381161@nixpkgs.nixlore.dev> <381161.rc1950904622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381161#discussion_r1952314601
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -270,6 +302,11 @@ in
>      nativeBuildInputs = [ protobuf ];
>    };
>  
> +  pyo3 = attrs: {
> +    nativeBuildInputs = [ pkg-config ];
> +    extraLinkFlags = [ "-L${python3}/lib" "-l${python3.libPrefix}" ];

This is because different versions and feature sets complain about different things. This does work though. PyO3 is a bit special, I'd like to also add a variant of `buildRustCrate` specifically to produce Python wheel from dependents of PyO3.
