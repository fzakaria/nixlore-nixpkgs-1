From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openmpi: 4.1.6 -> 5.0.3
Date: Wed, 14 Aug 2024 14:18:12 +0000
Message-ID: <327438.rc1717023166@nixpkgs.nixlore.dev>
In-Reply-To: <327438.patch.da423c7975b4@nixpkgs.nixlore.dev>
References: <327438@nixpkgs.nixlore.dev> <327438.patch.da423c7975b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327438#discussion_r1717023166
X-GitHub-Login: FRidh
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

This comment gets interpolated and therefore requires `pmix` which is not available on Darwin.
