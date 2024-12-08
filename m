From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sun, 08 Dec 2024 06:41:12 +0000
Message-ID: <362844.rc1874626684@nixpkgs.nixlore.dev>
In-Reply-To: <362844.patch.f94b4bd94574@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev> <362844.patch.f94b4bd94574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#discussion_r1874626684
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

Btw. Here is a faster way to compute unique string sets: https://github.com/NixOS/nixpkgs/pull/355616/files#diff-747a1e19dd64dc3c078800ad4bbcc30f4368af5c562960ac2437049684b694dbR1831
