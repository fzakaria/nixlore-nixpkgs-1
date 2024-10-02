From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pdns: 4.9.1 -> 4.9.2
Date: Wed, 02 Oct 2024 14:38:36 +0000
Message-ID: <345153.rc1784654931@nixpkgs.nixlore.dev>
In-Reply-To: <345153.rc1780100405@nixpkgs.nixlore.dev>
References: <345153@nixpkgs.nixlore.dev> <345153.rc1780100405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345153#discussion_r1784654931
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/pdns/default.nix b/pkgs/servers/dns/pdns/default.nix
> @@ -53,10 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-D_FILE_OFFSET_BITS=64"
> -  ]);
> +  env.NIX_CFLAGS_COMPILE = toString (
> +    lib.optionals stdenv.hostPlatform.is32bit [
> +      "-D_TIME_BITS=64"
> +      "-D_FILE_OFFSET_BITS=64"
> +    ]
> +  );

Replaced this with an upstream configure option.
