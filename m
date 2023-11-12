From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix`: check fallback paths
Date: Sun, 12 Nov 2023 07:10:57 +0000
Message-ID: <266347.rc1390345525@nixpkgs.nixlore.dev>
In-Reply-To: <266347.rc1390225167@nixpkgs.nixlore.dev>
References: <266347@nixpkgs.nixlore.dev> <266347.rc1390225167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266347#discussion_r1390345525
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

The file is used by `nixos-rebuild` and `nix upgrade-nix` https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-upgrade-nix.html#description

The test has to be attached to nixVersions.stable in some way for ofborg to run it
