From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.defaultCrateOverrides: adding native support for PyO3 and mlua-sys
Date: Tue, 11 Feb 2025 13:58:19 +0000
Message-ID: <381161.rc1950904622@nixpkgs.nixlore.dev>
In-Reply-To: <381161.patch.e20c3fa0a88e@nixpkgs.nixlore.dev>
References: <381161@nixpkgs.nixlore.dev> <381161.patch.e20c3fa0a88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381161#discussion_r1950904622
X-GitHub-Login: alyssais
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

It needs pkg-config, but then also needs you to manually specify the link flags rather than getting them from pkg-config?
