From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.jax: 0.4.38 -> 0.5.0
Date: Tue, 21 Jan 2025 15:41:57 +0000
Message-ID: <374810.rc1923957801@nixpkgs.nixlore.dev>
In-Reply-To: <374810.rc1923044259@nixpkgs.nixlore.dev>
References: <374810@nixpkgs.nixlore.dev> <374810.rc1923044259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374810#discussion_r1923957801
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
> @@ -39,42 +39,42 @@ let
> [...]
> -      hash = "sha256-nULpmc1k3VZ8FJ7Wj3k5K6iGRDZCGLtjbNzvoBl8kv4=";
> +      hash = "sha256-D0Q6azcpjt+weW/NvR+GzoWksIS2vT8fUKT7/Wfe2Gs=";
>      };
>      "3.10-aarch64-linux" = getSrcFromPypi {
>        platform = "manylinux2014_aarch64";
>        dist = "cp310";
> -      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
> +      hash = "";

But the fact that it's in `srcs`, just with an empty hash breaks the throw logic, right?

https://github.com/NixOS/nixpkgs/blob/efe536798ded4bb3bb9ea94847514c37b731d695/pkgs/development/python-modules/jax-cuda12-plugin/default.nix#L86-L89

Do we believe upstream will eventually upload aarch64 binaries and this a placeholder until then?
