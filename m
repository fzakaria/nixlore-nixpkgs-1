From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sat, 07 Dec 2024 15:44:48 +0000
Message-ID: <362844.rc1874507500@nixpkgs.nixlore.dev>
In-Reply-To: <362844.patch.f94b4bd94574@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev> <362844.patch.f94b4bd94574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#discussion_r1874507500
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  changed-paths =
> +    let
> +      rebuilds = lib.unique (diffAttrs.added ++ diffAttrs.changed);
> +
> +      rebuildsByKernel = groupByKernel rebuilds;
> +      rebuildCountByKernel = lib.mapAttrs (
> +        kernel: kernelRebuilds: lib.length kernelRebuilds
> +      ) rebuildsByKernel;

We could put those in the `toJSON` call below but it would require a `rec`. I don't know what is the recommended way.
