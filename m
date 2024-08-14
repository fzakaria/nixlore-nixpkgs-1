From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openmpi: 4.1.6 -> 5.0.3
Date: Wed, 14 Aug 2024 14:34:49 +0000
Message-ID: <327438.rc1717053279@nixpkgs.nixlore.dev>
In-Reply-To: <327438.rc1717023166@nixpkgs.nixlore.dev>
References: <327438@nixpkgs.nixlore.dev> <327438.rc1717023166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327438#discussion_r1717053279
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -1,136 +1,270 @@
> [...]
> +              --replace-fail \
> +                compiler=${lib.elemAt wrapperDataSubstitutions.${part2} 0} \
> +                compiler=${lib.elemAt wrapperDataSubstitutions.${part2} 1}
> +          ''
> +        ))
> +        (lib.concatStringsSep "\n")
> +      ]}
> +      # A symlink to ${lib.getDev pmix}/bin/pmixcc upstreeam puts here as well

> This comment gets interpolated and therefore requires `pmix` which is not available on Darwin.

pmix is available on Darwin since https://github.com/NixOS/nixpkgs/pull/333016 .
