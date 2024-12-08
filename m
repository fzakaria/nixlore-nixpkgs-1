From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sun, 08 Dec 2024 06:45:08 +0000
Message-ID: <362844.rc1874627059@nixpkgs.nixlore.dev>
In-Reply-To: <362844.rc1874626684@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev> <362844.rc1874626684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#discussion_r1874627059
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
> @@ -0,0 +1,125 @@
> [...]
> +  groupByKernel =
> +    systemPaths:
> +    let
> +      systemPaths' = builtins.map _processSystemPath systemPaths;
> +
> +      filterKernel =
> +        kernel:
> +        lib.unique (

lib.unique is O(n^2)
