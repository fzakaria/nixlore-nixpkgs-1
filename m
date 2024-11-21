From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Thu, 21 Nov 2024 16:53:25 +0000
Message-ID: <357830.rc1852514047@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1852359725@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1852359725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1852514047
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,178 @@
> [...]
> +      # These need to be present in the working directory
> +      preStart = ''
> +        for dir in templates; do
> +          if [ ! -e "${cfg.dataDir}"/$dir ]; then
> +            rsync -a --chmod=u=rwX,go=rX "${cfg.package}/share/$dir" "${cfg.dataDir}/"
> +          fi
> +        done
> +      '';

Does it make sense to always rsync the templates (without conditions)? That way, they're always the same as the ones in the package.
