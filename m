From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Fri, 09 Aug 2024 16:45:46 +0000
Message-ID: <332752.rc1711792518@nixpkgs.nixlore.dev>
In-Reply-To: <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1711792518
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -65,14 +73,22 @@ let
> [...]
> -  (cd $out; ${xorg.lndir}/bin/lndir ${drv})
> +runCommand "${drv.name}-compressed"
> +  (
> +    {
> +      nativeBuildInputs = [ xorg.lndir ];
> +    }
> +    // (lib.optionalAttrs (drv ? pname) { inherit (drv) pname; })
> +    // (lib.optionalAttrs (drv ? version) { inherit (drv) version; })

Can you help me understand why those 2 are needed for the wrappeijg derivation?
