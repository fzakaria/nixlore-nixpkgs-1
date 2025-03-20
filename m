From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: fix AGPL issues
Date: Thu, 20 Mar 2025 15:51:10 +0000
Message-ID: <390944.rc2005956156@nixpkgs.nixlore.dev>
In-Reply-To: <390944.patch.1520741eee4a@nixpkgs.nixlore.dev>
References: <390944@nixpkgs.nixlore.dev> <390944.patch.1520741eee4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390944#discussion_r2005956156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
> @@ -19,6 +19,12 @@ let
> [...]
>          };
>        });
> +      # pdm requires hishel and subsequentially pytest-regressions -> matplotlib -> ghostscript -> jbig2dec which is AGPL only
> +      matplotlib = super.matplotlib.override ({ enableGhostscript = false; });
> +      # pdm requires hishel and subsequentially moto -> graphql-core -> pytest-benchmark -> pygal-cairosvg -> cairocffi -> pikepdf -> jbig2dec which is AGPL only
> +      cairocffi = super.cairocffi.overridePythonAttrs (old: rec {
> +        doCheck = false;
> +      });

```suggestion
      # avoid many extra dependencies
      moto = super.moto.overridePythonAttrs (old: rec {
        doCheck = false;
      });
```
We can avoid a lot of dependencies by just not running moto's tests.
