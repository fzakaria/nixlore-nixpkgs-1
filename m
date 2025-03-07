From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 07 Mar 2025 12:48:30 +0000
Message-ID: <370444.rc1985009474@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1984829967@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1984829967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1985009474
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +                if file.secret then "secret" else "public"
> +              }/${input}/${file.name} "$in"/${input}/${file.name}
> +            '') (lib.attrValues config.vars.generators.${input}.files)}
> +          '') gen.dependencies}
> +
> +          # outputs
> +          out=$(mktemp -d)
> +          trap 'rm -rf $out' EXIT

It's also possible to have an array of cleanup function: https://github.com/Mic92/dotfiles/blob/4ce52e794985cf159e69e259e8b63d2f7cadfa22/pkgs/merge-when-green/script.sh#L10
