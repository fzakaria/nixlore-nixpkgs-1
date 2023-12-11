From: "nixdrin" <nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.rider: fix dotnet linking
Date: Mon, 11 Dec 2023 10:04:56 +0000
Message-ID: <272842.rc1422233104@nixpkgs.nixlore.dev>
In-Reply-To: <272842.rc1420567679@nixpkgs.nixlore.dev>
References: <272842@nixpkgs.nixlore.dev> <272842.rc1420567679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272842#discussion_r1422233104
X-GitHub-Login: nixdrin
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

This looks better, thanks! You might also want to check and re-apply the follow-up changes that were made:

https://github.com/NixOS/nixpkgs/commit/3b6d08dfdd9a202ff0bc4f2e5051e31d7796025a
https://github.com/NixOS/nixpkgs/commit/812e28f4918122c0d8c349482ee43d73fc0817f4

It's a bit of a mess sadly since I suspect half of the changes are still there but the other half has been lost :S
