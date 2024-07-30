From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Tue, 30 Jul 2024 10:52:07 +0000
Message-ID: <313497.rc1696755650@nixpkgs.nixlore.dev>
In-Reply-To: <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1696755650
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.sh b/pkgs/tools/nix/nixos-option/nixos-option.sh
> @@ -0,0 +1,94 @@
> [...]
> +    flakeAttr="nixosConfigurations.\"$hostname\""
> +  else
> +    flakeAttr="nixosConfigurations.\"$flakeAttr\""
> +  fi
> +  nix_args+=(--arg nixos "(builtins.getFlake \"$flake\").$flakeAttr")
> +fi
> +
> +if [[ -z $flake ]]; then

Still wrong, fix later
