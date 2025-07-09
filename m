From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: add linux support, clean up
Date: Wed, 09 Jul 2025 22:08:13 +0000
Message-ID: <423575.rc2196086773@nixpkgs.nixlore.dev>
In-Reply-To: <423575.patch.a24d6f385911@nixpkgs.nixlore.dev>
References: <423575@nixpkgs.nixlore.dev> <423575.patch.a24d6f385911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423575#discussion_r2196086773
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -72,49 +66,69 @@ let
> [...]
> +    env.CMAKE_ARGS =
> +      let
> +        gguf-tools-src = fetchFromGitHub {
> +          owner = "antirez";
> +          repo = "gguf-tools";
> +          rev = "8fa6eb65236618e28fd7710a0fba565f7faa1848";
> +          hash = "sha256-15FvyPOFqTOr5vdWQoPnZz+mYH919++EtghjozDlnSA=";
> +        };

I moved this part closer to where it was being used.
