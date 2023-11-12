From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix`: check fallback paths
Date: Sun, 12 Nov 2023 04:08:44 +0000
Message-ID: <266347.rc1390327254@nixpkgs.nixlore.dev>
In-Reply-To: <266347.rc1390225167@nixpkgs.nixlore.dev>
References: <266347@nixpkgs.nixlore.dev> <266347.rc1390225167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266347#discussion_r1390327254
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -112,6 +113,37 @@ let
> [...]
> +            exit 1
> +          else
> +            echo "nix-fallback-paths versions up to date"
> +            touch $out
> +          fi
> +        '';
> +    }
> +    pkg;

> It'll have to be added to the nix attribute in any case, just like we add nixosTests.

That can be done in the `nixos` module for `nix`.

>  I can't think of a other place to put it.

I can: in `nixos/`.  These "fallback paths" are meaningless on non-NixOS uses of nixpkgs.
