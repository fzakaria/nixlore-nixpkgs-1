From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic x32 support
Date: Thu, 17 Apr 2025 09:08:37 +0000
Message-ID: <398802.rc2048555083@nixpkgs.nixlore.dev>
In-Reply-To: <398802.rc2048276117@nixpkgs.nixlore.dev>
References: <398802@nixpkgs.nixlore.dev> <398802.rc2048276117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398802#discussion_r2048555083
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -84,6 +84,9 @@ let
>            ../../build-support/setup-hooks/set-source-date-epoch-to-latest.sh
>            ../../build-support/setup-hooks/strip.sh
>          ]
> +        ++ lib.optionals hostPlatform.isX32 [
> +          ../../build-support/setup-hooks/move-libx32.sh
> +        ]

Yeah, for actually getting code into Nixpkgs, rebuilding the world once is vastly preferable over having less maintainable code forever.
