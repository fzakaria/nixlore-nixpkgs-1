From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.charliermarsh.ruff: 2023.60.0 -> 2024.4.0
Date: Thu, 15 Feb 2024 18:13:43 +0000
Message-ID: <283794.rc1491425878@nixpkgs.nixlore.dev>
In-Reply-To: <283794.patch.2c3ea631119f@nixpkgs.nixlore.dev>
References: <283794@nixpkgs.nixlore.dev> <283794.patch.2c3ea631119f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283794#discussion_r1491425878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -753,18 +753,36 @@ let
> [...]
> +        in {
>            name = "ruff";
>            publisher = "charliermarsh";
> -          version = "2023.60.0";
> -          sha256 = "sha256-qgwud2gzHLHID45VxDlngFMoks5O3pTHQe+Q7bdf8+I=";
> -        };
> +          version = "2024.4.0";
> +        } // sources.${stdenv.system};

```suggestion
        } // sources.${stdenv.system} or throw "Unsupported system ${stdenv.system}";
```
