From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix`: check fallback paths
Date: Sat, 11 Nov 2023 14:46:24 +0000
Message-ID: <266347.rc1390237282@nixpkgs.nixlore.dev>
In-Reply-To: <266347.rc1390225167@nixpkgs.nixlore.dev>
References: <266347@nixpkgs.nixlore.dev> <266347.rc1390225167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266347#discussion_r1390237282
X-GitHub-Login: Artturin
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

It'll have to be added to the nix attribute in any case, just like we add nixosTests.

In my opinion it's ok to keep the definition here because I can't think of a other place to put it.
