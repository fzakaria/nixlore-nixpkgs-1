From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic x32 support
Date: Thu, 17 Apr 2025 06:13:41 +0000
Message-ID: <398802.rc2048302864@nixpkgs.nixlore.dev>
In-Reply-To: <398802.rc2048276117@nixpkgs.nixlore.dev>
References: <398802@nixpkgs.nixlore.dev> <398802.rc2048276117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398802#discussion_r2048302864
X-GitHub-Login: RossComputerGuy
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

I think we can do it at a later time unless there are critical changes which which cannot prevent a staging rebuild.
