From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Wed, 01 Jan 2025 23:10:21 +0000
Message-ID: <366046.rc1900474833@nixpkgs.nixlore.dev>
In-Reply-To: <366046.rc1894615047@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.rc1894615047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1900474833
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -0,0 +1,123 @@
> [...]
> +          # ".meta.position" has the following form:
> +          #   "pkgs/tools/package-management/nix/default.nix:155"
> +          # We transform it to the following:
> +          #   { file = "pkgs/tools/package-management/nix/default.nix"; }
> +          { file = lib.head (lib.splitString ":" (drv.meta.position or "")); }
> +        ]
> +      )
> +    ));

I feel like we can first start with a minimal feature set and make it more complex later. Now since ofborg has been shutdown and will be re-instantiated with only a smaller feature set.
