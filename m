From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Mon, 19 Aug 2024 11:05:17 +0000
Message-ID: <332752.rc1721617963@nixpkgs.nixlore.dev>
In-Reply-To: <332752.rc1711788454@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.rc1711788454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1721617963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -65,14 +73,22 @@ let
> [...]
> +      nativeBuildInputs = [ xorg.lndir ];
> +    }
> +    // (lib.optionalAttrs (drv ? pname) { inherit (drv) pname; })
> +    // (lib.optionalAttrs (drv ? version) { inherit (drv) version; })
> +  )
> +  ''
> +    mkdir $out
> +    (cd $out; lndir -silent ${drv})

Yeah, it just prints all the directories it creates which is really noisy.
