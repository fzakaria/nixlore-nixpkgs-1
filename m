From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic x32 support
Date: Thu, 17 Apr 2025 06:08:53 +0000
Message-ID: <398802.rc2048298053@nixpkgs.nixlore.dev>
In-Reply-To: <398802.rc2048276117@nixpkgs.nixlore.dev>
References: <398802@nixpkgs.nixlore.dev> <398802.rc2048276117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398802#discussion_r2048298053
X-GitHub-Login: dramforever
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

It would, but it would also rebuild the world for something rather inconsequential. I wasn't sure which one to use, so I used the solution that would make it convenient for me to make this work.
