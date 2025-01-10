From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 10 Jan 2025 16:02:00 +0000
Message-ID: <287852.rc1910582994@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1910582994
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/factor-vocabs/bresenham/default.nix b/pkgs/development/factor-vocabs/bresenham/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-cfQOlB877sofxo29ahlRHVpN3wYTUc/rFr9CJ89dsME=";
> +  };
> +
> +  meta = {
> +    description = "Bresenham's line interpolation algorithm";
> +    homepage = "https://github.com/Capital-EX/bresenham";
> +    license = lib.licenses.bsd2;
> +    maintainer = [ lib.maintainers.spacefrogg ];

Caught by the CI eval tests: It should be `meta.maintainers` instead of `meta.maintainer`.

```suggestion
    maintainers = with lib.maintainers; [ spacefrogg ];
```
