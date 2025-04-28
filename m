From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Mon, 28 Apr 2025 15:25:39 +0000
Message-ID: <400088.rc2063918907@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2063629823@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2063629823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2063918907
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cusfpredict/default.nix b/pkgs/development/python-modules/cusfpredict/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "darksidelemm";
> +    repo = "cusf_predictor_wrapper";
> +    rev = "f4352834a037e3e2bf01a3fd7d5a25aa482e27c6";
> +    hash = "sha256-C8/5x8tim6s0hWgCC7LpN1hesdVME5kpQFqDTEyXHtg=";
> +  };

How would this work in practice? It's a monorepo but there seems to be two distinct projects in the repo, each with a separate build system. Can they be combined into one package? Furthermore, if you want one without the other, wouldn't you still need to build both if we combined them? Chasemapper itself only needs `cusfpredict`, not the wrapper
