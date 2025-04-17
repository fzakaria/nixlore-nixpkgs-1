From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic x32 support
Date: Thu, 17 Apr 2025 05:48:22 +0000
Message-ID: <398802.rc2048276117@nixpkgs.nixlore.dev>
In-Reply-To: <398802.patch.de8d183aaa1c@nixpkgs.nixlore.dev>
References: <398802@nixpkgs.nixlore.dev> <398802.patch.de8d183aaa1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398802#discussion_r2048276117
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

Would it not be better to combine this with the existing move-lib64 hook, since they do basically the same thing?
