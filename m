From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.rider: fix dotnet linking
Date: Mon, 11 Dec 2023 09:33:14 +0000
Message-ID: <272842.rc1422178885@nixpkgs.nixlore.dev>
In-Reply-To: <272842.rc1420567679@nixpkgs.nixlore.dev>
References: <272842@nixpkgs.nixlore.dev> <272842.rc1420567679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272842#discussion_r1422178885
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -183,12 +184,13 @@ rec {
> [...]
> -        openssl
>          libxcrypt
>          lttng-ust_2_12
>          musl
> +        openssl
> +        stdenv.cc.cc
>        ];
> +      extraLdPath = [ icu openssl ];

Thanks for the suggestions, please have another look.
